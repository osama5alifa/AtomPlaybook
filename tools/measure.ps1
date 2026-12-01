# Records processes, services, RAM and disk. Changes nothing except writing its report.
# Use: run as administrator, 10 minutes after boot, on the same VM size every time.
#   powershell -ExecutionPolicy Bypass -File measure.ps1 -Label "0.1.0 Tiny"
param(
    [string]$Label = 'unlabelled',
    [string]$OutFile = (Join-Path ([Environment]::GetFolderPath('Desktop')) ("atom-measure-{0}.txt" -f (Get-Date -Format 'yyyyMMdd-HHmmss')))
)

$os = Get-CimInstance Win32_OperatingSystem
$ubr = (Get-ItemProperty 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion' -ErrorAction SilentlyContinue).UBR
$memory = Get-CimInstance Win32_PerfRawData_PerfOS_Memory
$processes = @(Get-Process)
$drive = Get-PSDrive -Name $env:SystemDrive.TrimEnd(':')

$report = New-Object System.Collections.Generic.List[string]
$report.Add("Label        : $Label")
$report.Add("Date         : $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')")
$report.Add("Windows      : $($os.Caption) build $($os.BuildNumber).$ubr")
$report.Add("Minutes up   : $([math]::Round(((Get-Date) - $os.LastBootUpTime).TotalMinutes))")
$report.Add("RAM total    : $([math]::Round($os.TotalVisibleMemorySize / 1KB)) MB")
$report.Add("RAM in use   : $([math]::Round(($os.TotalVisibleMemorySize - $os.FreePhysicalMemory) / 1KB)) MB")
$report.Add("Committed    : $([math]::Round($memory.CommittedBytes / 1MB)) MB")
$report.Add("Processes    : $($processes.Count)")
$report.Add("svchost      : $(@($processes | Where-Object { $_.Name -eq 'svchost' }).Count)")
$report.Add("Disk used    : $([math]::Round($drive.Used / 1GB, 2)) GB")

try {
    $agent = Get-MMAgent -ErrorAction Stop
    $report.Add("Compression  : $($agent.MemoryCompression)")
    $report.Add("Combining    : $($agent.PageCombining)")
} catch {
    $report.Add("MMAgent      : not readable ($($_.Exception.Message.Trim()))")
}

$atom = Get-ItemProperty 'HKLM:\SOFTWARE\Project Atom' -ErrorAction SilentlyContinue
if ($atom) { $report.Add("AtomOS keys  : build $($atom.DetectedBuild), browser $($atom.Browser) $($atom.BrowserInstall)") }

$report.Add('')
$report.Add('--- Processes (name, count, private working set MB)')
Get-CimInstance Win32_PerfRawData_PerfProc_Process |
    Where-Object { $_.Name -ne '_Total' -and $_.Name -ne 'Idle' } |
    Group-Object { $_.Name -replace '#\d+$', '' } |
    ForEach-Object {
        [pscustomobject]@{ Name = $_.Name; Count = $_.Count; MB = [math]::Round((($_.Group | Measure-Object WorkingSetPrivate -Sum).Sum) / 1MB, 1) }
    } |
    Sort-Object MB -Descending |
    ForEach-Object { $report.Add(('{0,-40} x{1,-3} {2,8}' -f $_.Name, $_.Count, $_.MB)) }

$report.Add('')
$report.Add('--- Running services (pid, name, start mode)')
Get-CimInstance Win32_Service -Filter "State='Running'" |
    Sort-Object ProcessId, Name |
    ForEach-Object { $report.Add(('{0,-7} {1,-45} {2}' -f $_.ProcessId, $_.Name, $_.StartMode)) }

Set-Content -LiteralPath $OutFile -Value $report -Encoding UTF8
$report | Select-Object -First 13
Write-Host "Saved: $OutFile"
