# Puts back what an older AtomOS took from Windows search.
#   Files   Windows 10: web engine helpers, as TrustedInstaller
#   Apps    shell packages, as the signed-in user
# Called by 31-search.yml.
param(
    [Parameter(Mandatory = $true)]
    [ValidateSet('Files', 'Apps')]
    [string]$Step
)
. (Join-Path $PSScriptRoot 'Atom-Common.ps1')

if ($Step -eq 'Files') {
    Invoke-AtomStep 'Search: files' {
        if ([Environment]::OSVersion.Version.Build -ge 22000) { return 'SKIPPED: Windows 10 only' }
        $missing = @()
        foreach ($name in 'MicrosoftEdgeCP.exe', 'MicrosoftEdgeSH.exe', 'MicrosoftEdgeBCHost.exe') {
            $file = Join-Path $env:SystemRoot "System32\$name"
            if (Test-Path -LiteralPath $file) { continue }
            $process = Start-Process -FilePath (Join-Path $env:SystemRoot 'System32\sfc.exe') -ArgumentList "/scanfile=$file" -WindowStyle Hidden -PassThru
            if (-not $process.WaitForExit(180000)) { $process.Kill() }
            if (-not (Test-Path -LiteralPath $file)) { $missing += $name }
        }
        if ($missing) { throw "still missing: $($missing -join ', ')" }
    }
    return
}

Invoke-AtomStep 'Search: apps' {
    $previous = (Get-AtomValue $atomKey 'PreviousInstall') -eq 1
    $count = 0
    $failed = @()
    foreach ($name in 'MicrosoftWindows.UndockedDevKit', 'Microsoft.AsyncTextService', 'MicrosoftWindows.Client.CBS', 'Microsoft.Windows.Search') {
        $folder = Get-Item -Path (Join-Path $env:SystemRoot "SystemApps\$($name)_*") -ErrorAction SilentlyContinue | Select-Object -First 1
        if (-not $folder) { continue }
        $manifest = Join-Path $folder.FullName 'AppxManifest.xml'
        if ((Test-Path -LiteralPath $manifest) -and ($previous -or -not (Get-AppxPackage -Name $name -ErrorAction SilentlyContinue))) {
            try { Register-AtomApp $manifest; $count++ } catch { $failed += "$name $($_.Exception.Message)" }
        }
    }
    if ($failed) { throw "$count registered. $($failed -join ', ')" }
    "$count registered"
}
