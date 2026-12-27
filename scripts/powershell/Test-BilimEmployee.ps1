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
$login = "bilim-$StaffId"
$folder = Join-Path $env:SystemDrive "BilimStaff\$login"
$marker = Join-Path $folder ("repeat-" + [guid]::NewGuid().ToString('N') + '.txt')
$token = [guid]::NewGuid().ToString('N')

function Assert-BilimFolderAcl($Acl, $EmployeeSid) {
    # Windows adds Synchronize to an Allow rule for Modify.
    $expected = @{
        'S-1-5-18' = 'FullControl'
        'S-1-5-32-544' = 'FullControl'
        $EmployeeSid.Value = 'Modify, Synchronize'
    }
    $rules = $Acl.GetAccessRules($true, $true, [System.Security.Principal.SecurityIdentifier])
    if (-not $Acl.AreAccessRulesProtected -or $rules.Count -ne 3) {
        throw 'Expected a protected folder with exactly three rules.'
    }
    foreach ($rule in $rules) {
        $sid = $rule.IdentityReference.Value
        if (-not $expected.ContainsKey($sid) -or $rule.AccessControlType -ne 'Allow' -or
            $rule.FileSystemRights -ne [System.Security.AccessControl.FileSystemRights]$expected[$sid] -or
            $rule.InheritanceFlags -ne 'ContainerInherit, ObjectInherit' -or
            $rule.PropagationFlags -ne 'None' -or $rule.IsInherited) {
            throw "Unexpected Windows folder permissions for $sid."
        }
        $expected.Remove($sid)
    }
}

function Get-EmployeeState {
    $user = Get-LocalUser -Name $login
    $members = Get-LocalGroupMember -Group 'Bilim-Staff'
    if (-not $user.Enabled -or $members.SID -notcontains $user.SID) {
        throw 'Windows account is disabled or missing from Bilim-Staff.'
    }
    $acl = Get-Acl -LiteralPath $folder
    Assert-BilimFolderAcl $acl $user.SID
    $remote = "id -u $login && id -gn $login && stat -c '%U %G %a' /home/$login"
    $result = @(ssh.exe -T $Ubuntu $remote)
    if ($LASTEXITCODE -ne 0 -or $result.Count -ne 3 -or $result[0] -notmatch '^\d+$' -or
        $result[1] -cne 'bilim-staff' -or $result[2] -cne "$login bilim-staff 700") {
        throw 'Check the Ubuntu account, group, home owner and permissions.'
    }
    [pscustomobject]@{ WindowsSID = $user.SID.Value; UbuntuUID = $result[0] }
}

try {
    & "$PSScriptRoot\New-BilimEmployee.ps1" -StaffId $StaffId -Ubuntu $Ubuntu | Out-Host
    $before = Get-EmployeeState
    [IO.File]::WriteAllText($marker, $token)
    & "$PSScriptRoot\New-BilimEmployee.ps1" -StaffId $StaffId -Ubuntu $Ubuntu | Out-Host
    $after = Get-EmployeeState
    if ($before.WindowsSID -ne $after.WindowsSID -or $before.UbuntuUID -ne $after.UbuntuUID) {
        throw 'Account identity changed on the second run.'
    }
    if ([IO.File]::ReadAllText($marker) -cne $token) { throw 'Test file changed.' }
    Write-Host "PASS: $login retained both IDs, staff membership, folder permissions and the Windows test file."
    $before, $after | Format-Table -AutoSize
} finally {
    if (Test-Path -LiteralPath $marker -PathType Leaf) { Remove-Item -LiteralPath $marker }
}
