# Removes OneDrive completely, on every profile, including C:\Users\<name>\OneDrive
# with everything in it. The wizard and the README say so.
# Called by 11-appx.yml as TrustedInstaller.
. (Join-Path $PSScriptRoot 'Atom-Common.ps1')

$oneDriveId = '{018D5C66-4533-4307-9B53-224DE2ED1FE6}'

# Name in 'User Shell Folders' and the place Windows gives the folder by default
$userFolders = @{
    'Desktop'                                = 'Desktop'
    '{754AC886-DF64-4CBA-86B5-F7FBF4FBCEF5}' = 'Desktop'
    'Personal'                               = 'Documents'
    '{F42EE2D3-909F-4907-8871-4C22FC0BF756}' = 'Documents'
    'My Pictures'                            = 'Pictures'
    '{0DDD015D-B06C-45D5-8C4C-F59713854639}' = 'Pictures'
    '{B7BEDE81-DF94-4682-A7D8-57A52620B86F}' = 'Pictures\Screenshots'
    'My Music'                               = 'Music'
    '{A0C69A99-21C8-4671-8703-7934162FCF1D}' = 'Music'
    'My Video'                               = 'Videos'
    '{35286A68-3C57-41A1-BBB1-0EAE73D76C95}' = 'Videos'
    '{374DE290-123F-4565-9164-39C4925E467B}' = 'Downloads'
    '{7D83EE9B-2244-4E70-B1F5-5393042AF1E4}' = 'Downloads'
    'Favorites'                              = 'Favorites'
    '{56784854-C6CB-462B-8169-88E350ACB882}' = 'Contacts'
    '{BFB9D5E0-C6A9-404C-B2B2-AE6DB6AF4968}' = 'Links'
    '{7D1D3A04-DEBB-4115-95CF-2F29DA2920DA}' = 'Searches'
    '{4C5C32FF-BB9D-43B0-B5B4-2D72E54EAAA4}' = 'Saved Games'
}

# Points Desktop, Documents, Pictures and the other user folders back to the profile
# when they lead into the OneDrive folder, and creates them. Returns how many changed.
function Restore-UserFolder([string]$hive, [string]$folder) {
    $oneDrive = Join-Path $folder 'OneDrive'
    $explorer = "$hive\Software\Microsoft\Windows\CurrentVersion\Explorer"
    $count = 0
    foreach ($list in 'User Shell Folders', 'Shell Folders') {
        $key = Get-Item -LiteralPath "$explorer\$list" -ErrorAction SilentlyContinue
        if (-not $key) { continue }
        foreach ($name in $key.GetValueNames()) {
            $raw = [string]$key.GetValue($name, '', 'DoNotExpandEnvironmentNames')
            # The variables belong to that user, not to the account this script runs as
            $path = $raw -replace '(?i)%USERPROFILE%', $folder.Replace('$', '$$') -replace '(?i)%OneDrive(Consumer)?%', $oneDrive.Replace('$', '$$')
            $path = $path.TrimEnd('\')
            if ($path -ne $oneDrive -and -not $path.StartsWith("$oneDrive\", [StringComparison]::OrdinalIgnoreCase)) { continue }
            $target = $userFolders[$name]
            if (-not $target) { $target = $path.Substring($oneDrive.Length).TrimStart('\') }
            if (-not $target) {
                Remove-ItemProperty -LiteralPath $key.PSPath -Name $name -Force -ErrorAction Stop
                continue
            }
            [void][IO.Directory]::CreateDirectory((Join-Path $folder $target))
            if ($list -eq 'User Shell Folders') { Set-AtomValue "$explorer\$list" $name "%USERPROFILE%\$target" ExpandString }
            else { Set-AtomValue "$explorer\$list" $name (Join-Path $folder $target) String }
            $count++
        }
    }
    return $count
}

# Clears what OneDrive wrote for one user
function Remove-UserEntry([string]$hive) {
    $windows = "$hive\Software\Microsoft\Windows\CurrentVersion"
    foreach ($run in 'Run', 'RunOnce') {
        foreach ($name in 'OneDrive', 'OneDriveSetup') { Remove-ItemProperty -LiteralPath "$windows\$run" -Name $name -Force -ErrorAction SilentlyContinue }
    }
    foreach ($name in 'OneDrive', 'OneDriveConsumer') { Remove-ItemProperty -LiteralPath "$hive\Environment" -Name $name -Force -ErrorAction SilentlyContinue }
    foreach ($key in "$hive\Software\Microsoft\OneDrive", "$windows\Uninstall\OneDriveSetup.exe", "$windows\Explorer\Desktop\NameSpace\$oneDriveId") {
        Remove-Item -LiteralPath $key -Recurse -Force -ErrorAction SilentlyContinue
    }
    $entry = "$hive\Software\Classes\CLSID\$oneDriveId"
    if (Test-Path -LiteralPath $entry) { Set-AtomValue $entry 'System.IsPinnedToNameSpaceTree' 0 }
}

Invoke-AtomStep 'OneDrive: uninstall' {
    Get-Process -Name 'OneDrive', 'OneDriveSetup', 'OneDriveStandaloneUpdater', 'FileCoAuth' -ErrorAction SilentlyContinue | Stop-Process -Force -ErrorAction SilentlyContinue
    # An installation for all users has its own uninstaller in Program Files
    $setup = @(Get-Item -Path (Join-Path $env:ProgramFiles 'Microsoft OneDrive\*\OneDriveSetup.exe') -ErrorAction SilentlyContinue)
    foreach ($file in $setup) {
        $process = Start-Process -FilePath $file.FullName -ArgumentList '/uninstall /allusers' -WindowStyle Hidden -PassThru
        if ($process -and -not $process.WaitForExit(60000)) { $process.Kill() }
    }
    "$($setup.Count) installation(s) for all users"
}

# Before the delete: without this the user would sign in to a missing Desktop
$noRegistry = @{}
$profiles = @()
Invoke-AtomStep 'OneDrive: user folders' {
    $script:moved = 0
    $script:profiles = @()
    Invoke-AtomUser {
        param($hive, $folder)
        $script:profiles += $folder
        # An error for one user must not leave out the next ones: the delete below is for all
        try {
            if (-not $hive) { throw 'the registry cannot be opened' }
            $script:moved += Restore-UserFolder $hive $folder
            Remove-UserEntry $hive
        } catch {
            $noRegistry[$folder] = $true
            Write-AtomLog 'OneDrive: user folders' 'INFO' "$($_.Exception.Message): $folder"
        }
    }
    "$($script:moved) folder setting(s) pointed back to the profile, $($noRegistry.Count) user(s) without a readable registry"
}

Invoke-AtomStep 'OneDrive: delete' {
    $users = [string](Get-AtomValue 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\ProfileList' 'ProfilesDirectory')
    if (-not $users) { throw 'the folder of the user profiles is unknown' }
    $left = @()
    # Default User and All Users are links to other folders, so they are skipped
    $folders = @(Get-ChildItem -LiteralPath $users -Directory -Force | Where-Object { -not $_.LinkType } | ForEach-Object { $_.FullName })
    # A user folder can also be on another drive
    foreach ($folder in $folders + $script:profiles | Sort-Object -Unique) {
        $keep = @()
        if ($noRegistry[$folder]) { $keep = @(Get-ChildItem -LiteralPath "$folder\OneDrive" -Directory -ErrorAction SilentlyContinue | ForEach-Object { $_.FullName }) }
        foreach ($path in 'OneDrive', 'AppData\Local\Microsoft\OneDrive', 'AppData\Local\OneDrive', 'AppData\Roaming\Microsoft\Windows\Start Menu\Programs\OneDrive.lnk') {
            $gone = try { Remove-AtomPath (Join-Path $folder $path) -TakeOwnership } catch { $false }
            if (-not $gone) { $left += Join-Path $folder $path }
        }
        # The settings of this user could not be read. Empty folders keep the sign-in working.
        foreach ($path in $keep) { [void][IO.Directory]::CreateDirectory($path) }
    }
    $machine = @(
        (Join-Path $env:ProgramData 'Microsoft OneDrive')
        (Join-Path $env:ProgramFiles 'Microsoft OneDrive')
        (Join-Path $env:SystemRoot 'System32\OneDriveSetup.exe')
        (Join-Path $env:SystemRoot 'SysWOW64\OneDriveSetup.exe')
        "$env:SystemDrive\OneDriveTemp"
    )
    if (${env:ProgramFiles(x86)}) { $machine += Join-Path ${env:ProgramFiles(x86)} 'Microsoft OneDrive' }
    foreach ($path in $machine) { if (-not (Remove-AtomPath $path -TakeOwnership)) { $left += $path } }
    if ($left) { throw "still there: $($left -join ', ')" }
}

Invoke-AtomStep 'OneDrive: registry and tasks' {
    $windows = 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion'
    foreach ($key in 'HKLM:\SOFTWARE\Microsoft\OneDrive', 'HKLM:\SOFTWARE\WOW6432Node\Microsoft\OneDrive', "$windows\WindowsStore\WindowsUpdate\OneDrive") {
        Remove-Item -LiteralPath $key -Recurse -Force -ErrorAction SilentlyContinue
    }
    foreach ($parent in 'Explorer\SyncRootManager', 'Explorer\AutoplayHandlers\Handlers', 'App Paths', 'Uninstall') {
        Get-ChildItem -LiteralPath "$windows\$parent" -ErrorAction SilentlyContinue |
            Where-Object { $_.PSChildName -like '*OneDrive*' } | Remove-Item -Recurse -Force -ErrorAction SilentlyContinue
    }
    # The entry in the File Explorer side bar
    foreach ($key in "HKLM:\SOFTWARE\Classes\CLSID\$oneDriveId", "HKLM:\SOFTWARE\WOW6432Node\Classes\CLSID\$oneDriveId") {
        if (Test-Path -LiteralPath $key) { Set-AtomValue $key 'System.IsPinnedToNameSpaceTree' 0 }
    }
    Get-ScheduledTask -ErrorAction SilentlyContinue | Where-Object { $_.TaskName -like '*OneDrive*' } |
        Unregister-ScheduledTask -Confirm:$false -ErrorAction SilentlyContinue

    # Windows starts the OneDrive setup for every new user from the default profile
    & reg.exe load 'HKLM\Atom_Default' (Join-Path (Get-AtomValue 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\ProfileList' 'Default') 'NTUSER.DAT') 2>$null | Out-Null
    $loaded = $LASTEXITCODE -eq 0
    $default = if ($loaded) { 'HKLM:\Atom_Default' } else { 'Registry::HKEY_USERS\AME_UserHive_Default' }
    if (Test-Path -LiteralPath $default) { Remove-UserEntry $default }
    if ($loaded) {
        [GC]::Collect(); [GC]::WaitForPendingFinalizers()
        & reg.exe unload 'HKLM\Atom_Default' 2>$null | Out-Null
    } elseif (-not (Test-Path -LiteralPath $default)) { throw 'the default profile could not be opened' }
}
