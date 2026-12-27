#Requires -Version 5.1
[CmdletBinding(DefaultParameterSetName='Guest')]
param(
    [Parameter(ParameterSetName='Host', Mandatory)]
    [switch]$FromVirtualBox,
    [Parameter(ParameterSetName='Guest')]
    [ValidatePattern('^[a-zA-Z0-9_][a-zA-Z0-9_.-]*@[a-zA-Z0-9][a-zA-Z0-9.-]*$')]
    [string]$Ubuntu = 'tima@10.0.2.3',
    [Parameter(ParameterSetName='Guest')]
    [ValidateRange(1,65535)][int]$Port = 22,
    [string]$OutputPath = '.\inventory.csv'
)
$ErrorActionPreference = 'Stop'

function Get-VirtualBoxRecord([string]$Name) {
    $config = & $vbox showvminfo $Name --machinereadable
    if ($LASTEXITCODE) { throw "Cannot read the configuration of $Name." }
    $settings = @{}
    foreach ($line in $config) {
        $key, $value = $line -split '=', 2
        if ($null -ne $value) { $settings[$key.Trim('"')] = $value.Trim('"') }
    }
    # Query only the active attachment, so snapshot parents are not counted twice.
    $capacityMiB = 0
    foreach ($key in $settings.Keys) {
        if ($key -notmatch '^(.+)-(\d+-\d+)$') { continue }
        $uuidKey = "$($Matches[1])-ImageUUID-$($Matches[2])"
        if (-not $settings.ContainsKey($uuidKey) -or $settings[$key] -match '\.iso$') { continue }
        $medium = & $vbox showmediuminfo disk $settings[$uuidKey]
        if ($LASTEXITCODE -or ($medium -join "`n") -notmatch '(?m)^Capacity:\s+(\d+) MBytes') {
            throw "Cannot read disk capacity for $Name / $key."
        }
        $capacityMiB += [long]$Matches[1]
    }
    if ([int]$settings.cpus -lt 1) { throw "Missing CPU count for $Name." }
    [pscustomobject]@{
        VM = $Name
        CPU = "$($settings.cpus) vCPU"
        vCPU = [int]$settings.cpus
        RAM_GiB = [int]$settings.memory / 1024
        Disk_GiB = $capacityMiB / 1024
        OS = $settings.ostype
        Source = 'VirtualBox configuration'
    }
}

if ($FromVirtualBox) {
    $vbox = if ($env:VBOX_MSI_INSTALL_PATH) {
        Join-Path $env:VBOX_MSI_INSTALL_PATH 'VBoxManage.exe'
    } else {
        (Get-Command VBoxManage.exe).Source
    }
    $windows = Get-VirtualBoxRecord 'win11'
    $linux = Get-VirtualBoxRecord 'ubuntu-server'
} else {
    $os = Get-CimInstance Win32_OperatingSystem
    $cpu = (Get-CimInstance Win32_Processor | Select-Object -ExpandProperty Name -Unique) -join ' / '
    $disk = (Get-CimInstance Win32_DiskDrive | Measure-Object -Property Size -Sum).Sum
    $windows = [pscustomobject]@{
        Hostname = $env:COMPUTERNAME
        CPU = $cpu.Trim()
        vCPU = (Get-CimInstance Win32_ComputerSystem).NumberOfLogicalProcessors
        RAM_GiB = [math]::Round($os.TotalVisibleMemorySize / 1MB, 2)
        Disk_GiB = [math]::Round($disk / 1GB, 2)
        OS = "$($os.Caption) $($os.Version)"
    }
    $script = Get-Content -LiteralPath "$PSScriptRoot\..\bash\inventory.sh" -Raw
    $json = ($script -replace "`r", '') | ssh.exe -T -p $Port $Ubuntu "tr -d '\r' | bash -s"
    if ($LASTEXITCODE -ne 0) { throw 'Ubuntu inventory failed. Check SSH and the Ubuntu address.' }
    $linux = $json | ConvertFrom-Json
    if (@($linux).Count -ne 1 -or -not $linux.Hostname) { throw 'Expected one named Ubuntu record.' }
}
foreach ($machine in @($windows, $linux)) {
    if (-not $machine.CPU -or -not $machine.OS -or $machine.vCPU -notmatch '^[1-9][0-9]*$' -or
        $machine.RAM_GiB -le 0 -or $machine.Disk_GiB -le 0) {
        throw 'Incomplete inventory. Check both machines.'
    }
}

$destination = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($OutputPath)
$temp = $destination + '.' + [guid]::NewGuid().ToString('N') + '.tmp'
try {
    @($windows, $linux) | Export-Csv -LiteralPath $temp -NoTypeInformation -Encoding UTF8
    if ([IO.File]::Exists($destination)) {
        [IO.File]::Replace($temp, $destination, [NullString]::Value)
    } else {
        [IO.File]::Move($temp, $destination)
    }
} finally {
    if (Test-Path -LiteralPath $temp) { Remove-Item -LiteralPath $temp }
}
Import-Csv -LiteralPath $destination
