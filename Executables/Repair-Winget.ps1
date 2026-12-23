# Keeps winget working. No profile removes it.
# Called by 70-final.yml as the signed-in user with administrator rights: Windows refuses
# to register an app for the SYSTEM account.
. (Join-Path $PSScriptRoot 'Atom-Common.ps1')

Invoke-AtomStep 'winget: app' {
    if (Get-AppxPackage -Name 'Microsoft.DesktopAppInstaller' -ErrorAction SilentlyContinue) { return 'present' }
    $folder = Get-Item -Path (Join-Path $env:ProgramFiles 'WindowsApps\Microsoft.DesktopAppInstaller_*_8wekyb3d8bbwe') -ErrorAction SilentlyContinue |
        Where-Object { Test-Path -LiteralPath (Join-Path $_.FullName 'AppxManifest.xml') } | Select-Object -Last 1
    if (-not $folder) { return 'SKIPPED: not on this PC' }
    Register-AtomApp (Join-Path $folder.FullName 'AppxManifest.xml')
    'registered again'
}

# The Store servers do not answer on Tiny. With that source in the list every winget
# search would wait for them and end with an error.
Invoke-AtomStep 'winget: Store source' {
    $winget = Join-Path $env:LOCALAPPDATA 'Microsoft\WindowsApps\winget.exe'
    if (-not (Test-Path -LiteralPath $winget)) { return 'SKIPPED: winget is not installed' }
    $tiny = Test-AtomOption 'profile-tiny'
    if (-not $tiny -and (Get-AtomValue $atomKey 'StoreSourceRemoved') -ne 1) { return 'SKIPPED: unchanged' }
    $arguments = if ($tiny) { 'source remove --name msstore' } else { 'source reset --name msstore --force' }
    $process = Start-Process -FilePath $winget -ArgumentList $arguments -WindowStyle Hidden -PassThru
    $null = $process.Handle   # needed so ExitCode can be read after the wait
    if (-not $process.WaitForExit(60000)) { $process.Kill(); throw 'winget did not answer' }
    # 0x8A150012: there is no source with this name
    if ($process.ExitCode -notin 0, -1978335214) { throw "winget exit code 0x$('{0:X8}' -f $process.ExitCode)" }
    Set-AtomValue $atomKey 'StoreSourceRemoved' ([int]$tiny)
    if ($tiny) { 'removed' } else { 'put back' }
}
