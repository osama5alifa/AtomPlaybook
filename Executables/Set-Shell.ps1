# Taskbar, Start menu and shortcuts of the signed-in user.
#   Pins            16-ui.yml, Tiny and Lite: taskbar pins, jump lists and recent items
#   StartMenu       16-ui.yml, Tiny and Lite: Start menu folders with old Windows tools
#   Terminal        16-ui.yml, Tiny and Lite: shortcuts of the removed Terminal app
#   PowerShell      16-ui.yml: keeps Windows PowerShell in the Start menu
#   WindowedGames   15-performance.yml: display settings for games in a window
#   Shortcuts       70-final.yml: shortcuts whose program is gone
param(
    [Parameter(Mandatory = $true)]
    [ValidateSet('Pins', 'StartMenu', 'Terminal', 'PowerShell', 'WindowedGames', 'Shortcuts')]
    [string]$Step
)
. (Join-Path $PSScriptRoot 'Atom-Common.ps1')

$userMenu = Join-Path $env:APPDATA 'Microsoft\Windows\Start Menu\Programs'
$allMenu = Join-Path $env:ProgramData 'Microsoft\Windows\Start Menu\Programs'
$taskbar = Join-Path $env:APPDATA 'Microsoft\Internet Explorer\Quick Launch\User Pinned\TaskBar'

# True only when it is certain that the target is gone. A drive that is not there now
# can be an external or network drive, and a shortcut without a target is a Store app.
function Test-DeadTarget([string]$target) {
    # A ? stands for a letter that the shortcut object cannot show, such as Arabic on an
    # English Windows. The real path is then unknown.
    if ($target -notmatch '^[A-Za-z]:\\' -or $target.Contains('?')) { return $false }
    $drive = [IO.DriveInfo]$target.Substring(0, 2)
    # Not ready: a drive that BitLocker still locks
    if ($drive.DriveType -ne 'Fixed' -or -not $drive.IsReady) { return $false }
    return -not (Test-Path -LiteralPath $target)
}

switch ($Step) {
    'Pins' {
        Invoke-AtomStep 'Shell: taskbar pins and recent items' {
            foreach ($name in 'Favorites', 'FavoritesResolve', 'QuickLaunch') {
                Remove-ItemProperty -LiteralPath 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\Taskband' -Name $name -Force -ErrorAction SilentlyContinue
            }
            # Jump lists are in subfolders of Recent
            Get-ChildItem -LiteralPath (Join-Path $env:APPDATA 'Microsoft\Windows\Recent') -File -Recurse -Force -ErrorAction SilentlyContinue |
                Where-Object { $_.Name -ne 'desktop.ini' } | Remove-Item -Force -ErrorAction SilentlyContinue
        }
    }
    'StartMenu' {
        Invoke-AtomStep 'Shell: Start menu folders' {
            $newUser = Join-Path $env:SystemDrive '\Users\Default\AppData\Roaming\Microsoft\Windows\Start Menu\Programs'
            $left = @()
            foreach ($menu in $userMenu, $allMenu, $newUser) {
                foreach ($name in 'Accessibility', 'Accessories', 'Maintenance', 'Administrative Tools', 'Windows Accessories', 'Windows Administrative Tools', 'Windows Ease of Access', 'Windows System') { if (-not (Remove-AtomPath (Join-Path $menu $name))) { $left += $name } }
            }
            if ($left) { throw "still there: $($left -join ', ')" }
        }
    }
    'Terminal' {
        Invoke-AtomStep 'Shell: Terminal shortcuts' {
            foreach ($folder in $userMenu, $allMenu, $taskbar) { [void](Remove-AtomPath (Join-Path $folder 'Windows Terminal.lnk')) }
        }
    }
    'PowerShell' {
        Invoke-AtomStep 'Shell: PowerShell shortcut' {
            $folder = Join-Path $userMenu 'Windows PowerShell'
            $link = Join-Path $folder 'Windows PowerShell.lnk'
            if (Test-Path -LiteralPath $link) { return 'SKIPPED: already there' }
            [void][IO.Directory]::CreateDirectory($folder)
            $program = Join-Path $env:SystemRoot 'System32\WindowsPowerShell\v1.0\powershell.exe'
            # Made in C:\Windows\Atom first: the shortcut object cannot save to a path with
            # letters outside the system code page, such as an Arabic user name
            [void][IO.Directory]::CreateDirectory($atomFolder)
            $new = Join-Path $atomFolder 'Windows PowerShell.lnk'
            $shortcut = (New-Object -ComObject WScript.Shell).CreateShortcut($new)
            $shortcut.TargetPath = $program
            $shortcut.WorkingDirectory = '%USERPROFILE%'
            $shortcut.IconLocation = $program
            $shortcut.Save()
            Copy-Item -LiteralPath $new -Destination $link -Force -ErrorAction Stop
            Remove-Item -LiteralPath $new -Force -ErrorAction SilentlyContinue
        }
    }
    'WindowedGames' {
        Invoke-AtomStep 'Games in a window' {
            if ([Environment]::OSVersion.Version.Build -lt 22000) { return 'SKIPPED: Windows 11 only' }
            $key = 'HKCU:\SOFTWARE\Microsoft\DirectX\UserGpuPreferences'
            $keep = @(([string](Get-AtomValue $key 'DirectXUserGlobalSettings')) -split ';' | Where-Object { $_ -and $_ -notlike 'SwapEffectUpgradeEnable=*' })
            if (-not ($keep -like 'VRROptimizeEnable=*')) { $keep += 'VRROptimizeEnable=1' }
            Set-AtomValue $key 'DirectXUserGlobalSettings' ((@($keep) + 'SwapEffectUpgradeEnable=1;') -join ';') String
        }
    }
    'Shortcuts' {
        # The Start menu and the taskbar only. Shortcuts on the Desktop belong to the user.
        Invoke-AtomStep 'Shell: dead shortcuts' {
            $shell = New-Object -ComObject WScript.Shell
            $count = 0
            foreach ($folder in $userMenu, $allMenu, $taskbar) {
                foreach ($link in Get-ChildItem -LiteralPath $folder -Filter '*.lnk' -File -Recurse -Force -ErrorAction SilentlyContinue) {
                    if (-not (Test-DeadTarget $shell.CreateShortcut($link.FullName).TargetPath)) { continue }
                    Remove-Item -LiteralPath $link.FullName -Force -ErrorAction SilentlyContinue
                    $count++
                }
            }
            "$count removed"
        }
    }
}
