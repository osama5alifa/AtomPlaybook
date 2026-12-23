# Sets the AtomOS picture as wallpaper, lock screen and default theme picture.
# Called by 19-wallpaper.yml as TrustedInstaller.
. (Join-Path $PSScriptRoot 'Atom-Common.ps1')

$wallpaper = Join-Path $env:SystemRoot 'Web\Wallpaper\Windows\ame_wallpaper_4K.bmp'
$script:pictureReady = $false

# Puts a new file in place of a file of Windows. Writing into the old one would also change the
# copy in the component store, because both names are the same file.
function Move-NewFile([string]$file) {
    if (Test-Path -LiteralPath $file) { [IO.File]::SetAttributes($file, 'Normal'); [IO.File]::Delete($file) }
    [IO.File]::Move("$file.new", $file)
}

Invoke-AtomStep 'Wallpaper: pictures' {
    Add-Type -AssemblyName System.Drawing
    $source = [System.Drawing.Image]::FromFile((Join-Path (Split-Path $PSScriptRoot -Parent) 'Images\img0.png'))
    $picture = New-Object System.Drawing.Bitmap($source)
    try {
        [void][IO.Directory]::CreateDirectory((Split-Path $wallpaper -Parent))
        $picture.Save($wallpaper, [System.Drawing.Imaging.ImageFormat]::Bmp)
        $script:pictureReady = $true
        # The pictures of Windows, under their own names
        foreach ($name in 'Wallpaper\Windows\img0.jpg', '4K\Wallpaper\Windows\img0_1920x1080.jpg', '4K\Wallpaper\Windows\img0_1920x1200.jpg',
            '4K\Wallpaper\Windows\img0_3840x2160.jpg', 'Wallpaper\Spotlight\img14.jpg', 'Screen\img100.jpg') {
            $file = Join-Path $env:SystemRoot "Web\$name"
            [void][IO.Directory]::CreateDirectory((Split-Path $file -Parent))
            $picture.Save("$file.new", [System.Drawing.Imaging.ImageFormat]::Jpeg)
            Move-NewFile $file
        }
    } finally { $picture.Dispose(); $source.Dispose() }
}

Invoke-AtomStep 'Wallpaper: default theme' {
    if (-not $pictureReady) { return 'SKIPPED: no picture' }
    $file = Join-Path $env:SystemRoot 'Resources\Themes\aero.theme'
    $bytes = [IO.File]::ReadAllBytes($file)
    # Latin 1 keeps every byte of a file that is not Unicode
    $encoding = if ($bytes[0] -eq 0xFF -and $bytes[1] -eq 0xFE) { [Text.Encoding]::Unicode } else { [Text.Encoding]::GetEncoding(28591) }
    $text = $encoding.GetString($bytes)
    $new = $text -replace '(?m)^Wallpaper=%SystemRoot%[^\r\n]*', "Wallpaper=$($wallpaper.Replace('$', '$$'))" -replace '(?m)^SystemMode=[^\r\n]*', 'SystemMode=Dark' -replace '(?m)^AppMode=[^\r\n]*', 'AppMode=Light'
    if ($new -cne $text) {
        [IO.File]::WriteAllBytes("$file.new", $encoding.GetBytes($new))
        Move-NewFile $file
    }
}

# Writes the wallpaper into the registry of one user. Windows draws it at the next sign-in.
function Set-UserWallpaper([string]$hive, [string]$folder) {
    $themes = Join-Path $folder 'AppData\Roaming\Microsoft\Windows\Themes'
    # A different picture on every screen, a slide show or Spotlight is a choice of the user
    if (Test-Path -LiteralPath (Join-Path $themes 'Transcoded_000')) { return }
    $spotlight = "$hive\SOFTWARE\Microsoft\Windows\CurrentVersion\DesktopSpotlight\Settings"
    if ((Get-AtomValue $spotlight 'EnabledState') -eq 1) { return }
    if ((Get-AtomValue "$hive\Control Panel\Desktop" 'WallPaper') -like '*DesktopSpotlight*') { return }

    Set-AtomValue "$hive\Control Panel\Desktop" 'WallPaper' $wallpaper String
    Set-AtomValue $spotlight 'EnabledState' 0
    $pictures = "$hive\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Wallpapers"
    Set-AtomValue $pictures 'BackgroundType' 0
    Set-AtomValue $pictures 'CurrentWallpaperPath' $wallpaper String
    # The scaled copy of the old picture
    foreach ($name in 'TranscodedWallpaper', 'CachedFiles') { [void](Remove-AtomPath (Join-Path $themes $name)) }
}

Invoke-AtomStep 'Wallpaper: users' {
    if (-not $pictureReady) { return 'SKIPPED: no picture' }
    Invoke-AtomUser { param($hive, $folder) if ($hive) { Set-UserWallpaper $hive $folder } }
    # Accounts that are made later. AME Wizard has this registry open.
    $default = 'Registry::HKEY_USERS\AME_UserHive_Default'
    if (Test-Path -LiteralPath $default) { Set-UserWallpaper $default (Join-Path $env:SystemDrive '\Users\Default') }
}

Invoke-AtomStep 'Lock screen: cached pictures' {
    $folders = @(Get-Item -Path (Join-Path $env:ProgramData 'Microsoft\Windows\SystemData\*\ReadOnly\LockScreen_*') -Force -ErrorAction SilentlyContinue)
    foreach ($folder in $folders) { [void](Remove-AtomPath $folder.FullName) }
    "$($folders.Count) removed"
}
