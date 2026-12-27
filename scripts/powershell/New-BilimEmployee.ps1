#Requires -Version 5.1
#Requires -RunAsAdministrator
[CmdletBinding()]
param(
    [Parameter(Mandatory)]
    [ValidateScript({ $_ -cmatch '\A[a-z][a-z0-9]{1,12}\z' })]
    [string]$StaffId,
    [ValidatePattern('^[a-zA-Z0-9_][a-zA-Z0-9_.-]*@[a-zA-Z0-9][a-zA-Z0-9.-]*$')]
    [string]$Ubuntu = 'tima@10.0.2.3'
)
$ErrorActionPreference = 'Stop'
if (-not [Environment]::Is64BitProcess -or (Get-CimInstance Win32_ComputerSystem).Model -notlike '*VirtualBox*') {
    throw 'Use 64-bit Windows PowerShell inside the VirtualBox guest.'
}
$login = "bilim-$StaffId"
$group = 'Bilim-Staff'
$marker = 'Bilim lab employee'
$folder = Join-Path $env:SystemDrive "BilimStaff\$login"
$source = (Resolve-Path "$PSScriptRoot\..\bash\new-employee.sh").Path
function Invoke-BilimOnboarding {
    $employee = Get-LocalUser | Where-Object Name -eq $login
    if ($employee -and $employee.Description -ne $marker) {
        throw "Unrelated account already exists: $login"
    }
    foreach ($path in @((Split-Path $folder), $folder)) {
        if (Test-Path -LiteralPath $path) {
            $item = Get-Item -LiteralPath $path -Force
            if (-not $item.PSIsContainer -or ($item.Attributes -band [IO.FileAttributes]::ReparsePoint)) {
                throw "Unexpected folder path: $path"
            }
        }
    }
    if (-not $employee -and (Test-Path -LiteralPath $folder)) {
        throw "Folder already exists without a matching account: $folder"
    }
    $staff = Get-LocalGroup | Where-Object Name -eq $group
    if ($staff -and $staff.Description -ne 'Bilim lab staff') {
        throw "Unrelated group already exists: $group"
    }

    # Upload a fresh copy and run Bash interactively so sudo and passwd can prompt.
    $remote = 'bilim-onboard-' + [guid]::NewGuid().ToString('N') + '.sh'
    & scp.exe $source "${Ubuntu}:$remote"
    if ($LASTEXITCODE -ne 0) { throw 'Upload failed. Check SSH, account and address.' }
    & ssh.exe -t $Ubuntu "sudo bash $remote $StaffId; result=`$?; rm -f -- $remote || echo 'WARNING: Could not remove $remote on Ubuntu' >&2; exit `$result"
    if ($LASTEXITCODE -ne 0) { throw 'Ubuntu onboarding failed. Correct the error and retry the same ID.' }

    if (-not $staff) {
        $staff = New-LocalGroup -Name $group -Description 'Bilim lab staff'
    }
    if (-not $employee) {
        $password = Read-Host "Initial Windows password for $login" -AsSecureString
        $employee = New-LocalUser -Name $login -Description $marker -Password $password
    }
    $users = Get-LocalGroup -SID 'S-1-5-32-545'
    foreach ($target in @($staff, $users)) {
        $members = Get-LocalGroupMember -Group $target
        if ($members.SID -notcontains $employee.SID) {
            Add-LocalGroupMember -Group $target -Member $employee
        }
    }
    if (-not (Test-Path -LiteralPath $folder)) {
        New-Item -ItemType Directory -Path $folder | Out-Null
    }
    $acl = New-Object System.Security.AccessControl.DirectorySecurity
    $acl.SetAccessRuleProtection($true, $false)
    foreach ($sid in @('S-1-5-18', 'S-1-5-32-544', $employee.SID.Value)) {
        $rights = if ($sid -eq $employee.SID.Value) { 'Modify' } else { 'FullControl' }
        $identity = [System.Security.Principal.SecurityIdentifier]::new($sid)
        $rule = [System.Security.AccessControl.FileSystemAccessRule]::new(
            $identity, $rights, 'ContainerInherit,ObjectInherit', 'None', 'Allow')
        $acl.AddAccessRule($rule)
    }
    Set-Acl -LiteralPath $folder -AclObject $acl
    $employee | Select-Object Name, SID, Enabled
    Get-LocalGroupMember -Group $staff | Where-Object SID -eq $employee.SID
    Get-Acl -LiteralPath $folder | Format-List Path, AccessToString
}

# All employees share one local group. Serialize across Windows sessions and IDs.
$mutex = [System.Threading.Mutex]::new($false, 'Global\BilimStaffOnboarding')
$held = $false
try {
    try {
        $held = $mutex.WaitOne([TimeSpan]::FromMinutes(5))
    } catch [System.Threading.AbandonedMutexException] {
        $held = $true
        Write-Warning 'Previous onboarding stopped unexpectedly. Rechecking state.'
    }
    if (-not $held) { throw 'Another onboarding is still running. Retry later.' }
    Invoke-BilimOnboarding
} finally {
    if ($held) { $mutex.ReleaseMutex() }
    $mutex.Dispose()
}
