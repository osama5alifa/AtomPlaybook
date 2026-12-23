# Removes the Edge browser. WebView2 is not the browser: it is the runtime in
# EdgeWebView that Windows 11 search and many apps draw their windows with, so its
# folder is never touched here.
# Called by 17-edge.yml as TrustedInstaller.
#   Uninstall     Edge's own uninstaller
#   Folders       the program folders of the browser. Tiny: also favorites, passwords and history
#   WebView2      Windows 11 with search kept: installs WebView2 again if it is missing
#   Updater       Edge Update, unless WebView2 still gets its security updates from it
#   Placeholder   Tiny: an empty old Edge program, so the old app is not registered again
#   Block         Tiny: denies Windows the Edge program folder. Others: no empty folder stays
#   Servers       Tiny: Edge servers in the hosts file. Others: takes them out
param(
    [Parameter(Mandatory = $true)]
    [ValidateSet('Uninstall', 'Folders', 'WebView2', 'Updater', 'Placeholder', 'Block', 'Servers')]
    [string]$Step
)
. (Join-Path $PSScriptRoot 'Atom-Common.ps1')

$programFolders = @(${env:ProgramFiles(x86)}, $env:ProgramFiles | Where-Object { $_ })
$webView = 'Microsoft\EdgeUpdate\Clients\{F3017226-FE2A-4295-8BDF-00C3A9A7E4C5}'

# Apps look for WebView2 by its version in the registry, so files alone are not enough
function Test-WebView2 {
    $version = Get-AtomValue "HKLM:\SOFTWARE\WOW6432Node\$webView" 'pv'
    if (-not $version) { $version = Get-AtomValue "HKLM:\SOFTWARE\$webView" 'pv' }
    if (-not $version -or $version -eq '0.0.0.0') { return $false }
    return [bool]($programFolders | Where-Object { Test-Path -LiteralPath (Join-Path $_ "Microsoft\EdgeWebView\Application\$version\msedgewebview2.exe") })
}

# Removes a scheduled task and what is left of it on the disk
function Remove-UpdaterTask {
    Get-ScheduledTask -ErrorAction SilentlyContinue | Where-Object { $_.TaskName -like 'MicrosoftEdgeUpdate*' -or $_.TaskPath -like '*EdgeUpdate*' } |
        Unregister-ScheduledTask -Confirm:$false -ErrorAction SilentlyContinue
    $tasks = Join-Path $env:SystemRoot 'System32\Tasks'
    foreach ($file in @(Get-Item -Path (Join-Path $tasks 'MicrosoftEdgeUpdate*') -Force -ErrorAction SilentlyContinue)) { [void](Remove-AtomPath $file.FullName -TakeOwnership) }
    [void](Remove-AtomPath (Join-Path $tasks 'Microsoft\EdgeUpdate') -TakeOwnership)
}

switch ($Step) {
    'Uninstall' {
        Invoke-AtomStep 'Edge: uninstall' {
            $setup = @($programFolders | ForEach-Object { Get-Item -Path (Join-Path $_ 'Microsoft\Edge\Application\*\Installer\setup.exe') -ErrorAction SilentlyContinue }) | Select-Object -First 1
            if (-not $setup) { return 'SKIPPED: no installed Edge found' }
            # Without --force-uninstall it opens a survey page, which has no browser to open in
            $process = Start-Process -FilePath $setup.FullName -ArgumentList '--uninstall --system-level --force-uninstall --verbose-logging' -WindowStyle Hidden -PassThru
            $null = $process.Handle   # needed so ExitCode can be read after the wait
            if (-not $process.WaitForExit(120000)) { $process.Kill(); throw 'the uninstaller did not end within 2 minutes' }
            # Outside Europe it refuses with 93. The next step deletes the folders in every case
            "exit code $($process.ExitCode)"
        }
    }
    'Folders' {
        Invoke-AtomStep 'Edge: folders' {
            Get-Process -Name 'msedge', 'MicrosoftEdgeUpdate' -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue
            $paths = @($programFolders | ForEach-Object { Join-Path $_ 'Microsoft\Edge' })
            # EdgeCore shares its files with WebView2
            if (-not (Test-WebView2)) { $paths += $programFolders | ForEach-Object { Join-Path $_ 'Microsoft\EdgeCore' } }
            $paths += Join-Path $env:PUBLIC 'Desktop\Microsoft Edge.lnk'
            $paths += Join-Path $env:ProgramData 'Microsoft\Windows\Start Menu\Programs\Microsoft Edge.lnk'
            $paths += Join-Path $env:ProgramData 'Microsoft\Edge'
            Invoke-AtomUser {
                param($hive, $folder)
                # 'User Data' holds favorites and saved passwords, for the user to export or import
                $data = Join-Path $folder 'AppData\Local\Microsoft\Edge'
                if (Test-AtomOption 'profile-tiny') { $data } else { Get-ChildItem -LiteralPath $data -Force -ErrorAction SilentlyContinue | Where-Object { $_.Name -ne 'User Data' } | ForEach-Object { $_.FullName } }
                foreach ($path in 'AppData\Roaming\Microsoft\Edge', 'AppData\Roaming\Microsoft\Windows\Start Menu\Programs\Microsoft Edge.lnk', 'Desktop\Microsoft Edge.lnk') {
                    Join-Path $folder $path
                }
            } | ForEach-Object { $paths += $_ }
            $paths += Get-Item -Path (Join-Path $env:SystemRoot 'SystemApps\Microsoft.MicrosoftEdge_*') -ErrorAction SilentlyContinue | ForEach-Object { $_.FullName }
            $left = @($paths | Where-Object { -not (Remove-AtomPath $_ -TakeOwnership) })
            # The updater stays for WebView2. With this entry it would still look after the browser
            foreach ($list in 'Clients', 'ClientState', 'ClientStateMedium') {
                foreach ($base in 'HKLM:\SOFTWARE\WOW6432Node', 'HKLM:\SOFTWARE') { Remove-Item -LiteralPath "$base\Microsoft\EdgeUpdate\$list\{56EB18F8-B008-4CBD-B6D2-8C97FE7E9062}" -Recurse -Force -ErrorAction SilentlyContinue }
            }
            if ($left) { throw "still there: $($left -join ', ')" }
        }
    }
    'WebView2' {
        Invoke-AtomStep 'Edge: WebView2' {
            # Older versions removed the updater and kept WebView2, which then got no security fixes
            $updater = (Test-AtomOption 'profile-tiny') -or (Test-Path -LiteralPath 'HKLM:\SYSTEM\CurrentControlSet\Services\edgeupdate')
            $installed = Test-WebView2
            if ($installed -and $updater) { Set-AtomValue $atomKey 'WebView2' 'kept' String; return 'kept' }
            if (-not $installed -and ([Environment]::OSVersion.Version.Build -lt 22000 -or (Get-AtomValue $atomKey 'KeepSearch') -ne 1)) {
                Set-AtomValue $atomKey 'WebView2' 'not installed' String
                return 'SKIPPED: not installed, and not needed for search'
            }
            Set-AtomValue $atomKey 'WebView2' $(if ($installed) { 'kept, without its updater' } else { 'install failed' }) String
            # An earlier AtomOS may have blocked every program of the updater
            $policy = 'HKLM:\SOFTWARE\Policies\Microsoft\EdgeUpdate'
            foreach ($name in 'Install', 'Update') { Set-AtomValue $policy "$name{F3017226-FE2A-4295-8BDF-00C3A9A7E4C5}" 1 }
            # Microsoft's standalone installer: x64 2124701, ARM64 2099616
            $link = if ($env:PROCESSOR_ARCHITECTURE -eq 'ARM64') { '2099616' } else { '2124701' }
            $setup = Join-Path $env:SystemRoot 'Temp\AtomWebView2Setup.exe'
            $ProgressPreference = 'SilentlyContinue'   # the progress bar makes the download many times slower
            [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
            try {
                Invoke-WebRequest -Uri "https://go.microsoft.com/fwlink/?linkid=$link" -OutFile $setup -UseBasicParsing -TimeoutSec 300 -ErrorAction Stop
                $signature = Get-AuthenticodeSignature -LiteralPath $setup
                if ($signature.Status -ne 'Valid' -or $signature.SignerCertificate.Subject -notmatch 'O=Microsoft Corporation') { throw 'the download is not signed by Microsoft' }
                $process = Start-Process -FilePath $setup -ArgumentList '/silent /install' -WindowStyle Hidden -PassThru
                if (-not $process.WaitForExit(600000)) { $process.Kill() }
            } finally { Remove-Item -LiteralPath $setup -Force -ErrorAction SilentlyContinue }
            if (-not (Test-WebView2)) { throw 'WebView2 is still missing after the install' }
            Set-AtomValue $atomKey 'WebView2' 'reinstalled' String
            'reinstalled'
        }
    }
    'Updater' {
        Invoke-AtomStep 'Edge: updater' {
            # Tiny has no updates at all. Elsewhere WebView2 needs this program to get security fixes.
            if ((Test-WebView2) -and -not (Test-AtomOption 'profile-tiny')) {
                foreach ($name in 'edgeupdate', 'edgeupdatem') {
                    # Its two scheduled tasks start it when needed
                    if (Test-Path -LiteralPath "HKLM:\SYSTEM\CurrentControlSet\Services\$name") { Set-AtomValue "HKLM:\SYSTEM\CurrentControlSet\Services\$name" 'Start' 3 }
                }
                return 'kept for WebView2, started by its tasks only'
            }
            Get-Process -Name 'MicrosoftEdgeUpdate*' -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue
            foreach ($name in 'edgeupdate', 'edgeupdatem') {
                & sc.exe stop $name 2>$null | Out-Null
                & sc.exe delete $name 2>$null | Out-Null
            }
            Remove-UpdaterTask
            # Only the folders: the registry of the updater also holds the entry of WebView2
            $paths = @($programFolders | ForEach-Object { Join-Path $_ 'Microsoft\EdgeUpdate' }) + (Join-Path $env:ProgramData 'Microsoft\EdgeUpdate')
            $left = @($paths | Where-Object { -not (Remove-AtomPath $_ -TakeOwnership) })
            if ($left) { throw "still there: $($left -join ', ')" }
            'removed'
        }
    }
    'Placeholder' {
        Invoke-AtomStep 'Edge: placeholder' {
            $file = Join-Path $env:SystemRoot 'SystemApps\Microsoft.MicrosoftEdge_8wekyb3d8bbwe\MicrosoftEdge.exe'
            [void][IO.Directory]::CreateDirectory((Split-Path $file -Parent))
            if (-not (Test-Path -LiteralPath $file)) { [IO.File]::WriteAllText($file, '') }
            [IO.File]::SetAttributes($file, 'ReadOnly, Hidden, System')
        }
    }
    'Block' {
        Invoke-AtomStep 'Edge: folder block' {
            foreach ($base in $programFolders) {
                $folder = Join-Path $base 'Microsoft\Edge'
                # Windows Update runs the Edge setup when it finds this folder, and that fails in an
                # empty one. The update is then rolled back, the yearly one too:
                # learn.microsoft.com/answers/questions/438288
                if (-not (Test-AtomOption 'profile-tiny')) {
                    if (Test-Path -LiteralPath (Join-Path $folder 'Application\msedge.exe')) { throw 'Edge is still installed' }
                    if (-not (Remove-AtomPath $folder -TakeOwnership)) { throw "still there: $folder" }
                    continue
                }
                [void][IO.Directory]::CreateDirectory($folder)
                # S-1-5-18 is SYSTEM, whose name differs per Windows language
                & icacls.exe $folder /deny '*S-1-5-18:(OI)(CI)(F)' /C /Q 2>$null | Out-Null
                if ($LASTEXITCODE -ne 0) { throw "icacls exit code $LASTEXITCODE" }
            }
        }
    }
    'Servers' {
        Invoke-AtomStep 'Edge: server block' {
            Set-AtomHosts 'Edge servers' $(if (Test-AtomOption 'profile-tiny') { 'edge.microsoft.com', 'config.edge.skype.com' })
        }
    }
}
