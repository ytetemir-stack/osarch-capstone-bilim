#Requires -Version 5.1
[CmdletBinding()]
param(
    [ValidatePattern('^[a-zA-Z0-9_][a-zA-Z0-9_.-]*@[a-zA-Z0-9][a-zA-Z0-9.-]*$')]
    [string]$Ubuntu = 'tima@10.0.2.3',
    [ValidateRange(1,65535)][int]$Port = 22,
    [string]$OutputPath = '.\inventory.csv'
)
$ErrorActionPreference = 'Stop'
$os = Get-CimInstance Win32_OperatingSystem
$cpu = (Get-CimInstance Win32_Processor | Select-Object -ExpandProperty Name -Unique) -join ' / '
$disk = (Get-CimInstance Win32_DiskDrive | Measure-Object -Property Size -Sum).Sum
$windows = [pscustomobject]@{
    Hostname = $env:COMPUTERNAME
    CPU = $cpu.Trim()
    RAM_GiB = [math]::Round($os.TotalVisibleMemorySize / 1MB, 2)
    Disk_GiB = [math]::Round($disk / 1GB, 2)
    OS = "$($os.Caption) $($os.Version)"
}

$script = Get-Content -LiteralPath "$PSScriptRoot\..\bash\inventory.sh" -Raw
$json = ($script -replace "`r", '') | ssh.exe -T -p $Port $Ubuntu "tr -d '\r' | bash -s"
if ($LASTEXITCODE -ne 0) { throw 'Ubuntu inventory failed. Check SSH and the Ubuntu address.' }
$linux = $json | ConvertFrom-Json
if (@($linux).Count -ne 1) { throw 'Expected exactly one Ubuntu record.' }
foreach ($machine in @($windows, $linux)) {
    if (-not $machine.Hostname -or -not $machine.CPU -or -not $machine.OS -or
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
