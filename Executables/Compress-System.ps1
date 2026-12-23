# Tiny: compresses Windows and the programs again with LZX, the strongest format.
# compact.exe skips files that are compressed already, and CompactOS has done that for
# most of Windows, so /F is needed.
# Called by 72-compact.yml as TrustedInstaller.
param([int]$Minutes = 90)
. (Join-Path $PSScriptRoot 'Atom-Common.ps1')

$compact = Join-Path $env:SystemRoot 'System32\compact.exe'

# These are read before the Windows file system driver is up and keep the CompactOS
# format. The component store and the driver store hold hard links to the same files.
# Panther and LiveKernelReports are emptied later.
$keepWindows = 'Boot', 'Fonts', 'INF', 'apppatch', 'WinSxS', 'System32', 'Temp', 'SoftwareDistribution', 'Logs', 'Prefetch', 'Panther', 'LiveKernelReports'
$keepSystem = 'Boot', 'CodeIntegrity', 'config', 'drivers', 'DriverStore', 'CatRoot', 'catroot2', 'LogFiles', 'winevt', 'sru', 'SMI', 'PlatformManifest'
$keepFile = '\.(sys|efi|nls|wim)$|^(ntoskrnl|ntkrla57|winload|winresume|securekernel|hv|tcbla|tcbload|smss|autochk|csrss|ntdll|hal|ci|skci|kd|mcupdate|bootvid|bootres|pshed|apisetschema|ext-ms|api-ms|symcrypt|microcode)'
# A folder of programs above this size is almost always a game. It would take very long,
# start slower, and lose the compression with the next update of the game.
$largest = 10GB

function Get-SystemFile([string]$folder) {
    [IO.Directory]::GetFiles($folder) | ForEach-Object { Split-Path $_ -Leaf } | Where-Object { $_ -match '\.(exe|dll|cpl|ocx|mui|msc|ax|tlb)$' -and $_ -notmatch $keepFile }
}

# True when the files below this folder are larger than the limit, or when it holds a link to
# another folder: compact.exe follows it, for example into a game library on another drive
function Test-LeftOut([string]$folder, [long]$limit) {
    $size = [long]0
    $folders = New-Object 'System.Collections.Generic.Stack[IO.DirectoryInfo]'
    $folders.Push([IO.DirectoryInfo]$folder)
    while ($folders.Count) {
        try {
            foreach ($item in $folders.Pop().EnumerateFileSystemInfos()) {
                if ($item -is [IO.FileInfo]) { $size += $item.Length }
                elseif ($item.Attributes -band [IO.FileAttributes]::ReparsePoint) { return $true }
                else { $folders.Push($item) }
            }
        } catch { }
        if ($size -gt $limit) { return $true }
    }
    return $false
}

# compact.exe takes a long list of names, but a command line is limited to 32767 characters
function Split-Name([string[]]$names, [int]$limit = 30000) {
    $line = ''
    foreach ($name in $names) {
        if ($line.Length + $name.Length + 3 -gt $limit) { $line; $line = '' }
        $line += " `"$name`""
    }
    if ($line) { $line }
}

function Invoke-Compact([string]$arguments, [string]$folder) {
    # /I goes on after files that are in use, and then the exit code says nothing useful.
    # Never stopped in the middle of a file: the time limit counts between two folders.
    Start-Process -FilePath $compact -ArgumentList $arguments -WorkingDirectory $folder -WindowStyle Hidden -Wait
}

Invoke-AtomStep 'LZX compression' {
    $end = [DateTime]::UtcNow.AddMinutes($Minutes)
    $drive = New-Object IO.DriveInfo $env:SystemDrive
    $before = $drive.AvailableFreeSpace
    $system = Join-Path $env:SystemRoot 'System32'
    $folders = @(Get-ChildItem -LiteralPath $env:SystemRoot -Directory -Force | Where-Object { -not $_.LinkType -and $keepWindows -notcontains $_.Name })
    $folders += @(Get-ChildItem -LiteralPath $system -Directory -Force | Where-Object { -not $_.LinkType -and $keepSystem -notcontains $_.Name })
    $large = @()
    foreach ($path in $env:ProgramFiles, ${env:ProgramFiles(x86)}, $env:ProgramData) {
        if (-not $path) { continue }
        foreach ($folder in Get-ChildItem -LiteralPath $path -Directory -Force | Where-Object { -not $_.LinkType }) {
            if (Test-LeftOut $folder.FullName $largest) { $large += $folder.Name } else { $folders += $folder }
        }
    }
    $left = 0
    # The files of System32 itself come first: they are few and always there
    foreach ($names in Split-Name (Get-SystemFile $system)) { Invoke-Compact "/C /A /I /F /Q /EXE:LZX$names" $system }
    foreach ($folder in $folders) {
        if ([DateTime]::UtcNow -gt $end) { $left++; continue }
        Invoke-Compact "/C /S:`"$($folder.FullName)`" /A /I /F /Q /EXE:LZX" $folder.FullName
    }
    $text = "$([math]::Round(($drive.AvailableFreeSpace - $before) / 1GB, 2)) GB freed"
    if ($left) { $text += ", $left of $($folders.Count) folders not done within $Minutes minutes" }
    if ($large) { $text += ", left out because of their size or a link: $($large -join ', ')" }
    $text
}
