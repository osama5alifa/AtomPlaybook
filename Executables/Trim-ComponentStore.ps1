# Tiny: deletes files that exist only in the component store (C:\Windows\WinSxS).
# Most files there are hard links to files in System32. Deleting those frees nothing,
# so only files with a single link are looked at. The copy of the last update in
# C:\Windows\servicing\LCU and the base image of Windows Sandbox go too.
# After this no update, repair or DISM work is possible any more, which Tiny accepts.
# Called by 24-shrink.yml as TrustedInstaller.
#   -Analyze   lists the candidates with size and reason. Changes nothing.
#   -Task      used by the one-time startup task
param(
    [switch]$Analyze,
    [switch]$Task,
    [string]$Store = (Join-Path $env:SystemRoot 'WinSxS'),
    [string]$List
)
. (Join-Path $PSScriptRoot 'Atom-Common.ps1')

$taskName = 'Atom-TrimComponentStore'
$maxStarts = 5

if (-not ('Atom.File' -as [type])) {
    Add-Type -Namespace Atom -Name File -MemberDefinition @'
[StructLayout(LayoutKind.Sequential, Pack = 4)]
public struct Info {
    public uint Attributes; public long Creation; public long Access; public long Write;
    public uint Volume; public uint SizeHigh; public uint SizeLow; public uint Links; public uint IndexHigh; public uint IndexLow;
}
[DllImport("kernel32.dll", CharSet = CharSet.Unicode, SetLastError = true)]
static extern Microsoft.Win32.SafeHandles.SafeFileHandle CreateFileW(string name, uint access, uint share, IntPtr security, uint mode, uint flags, IntPtr template);
[DllImport("kernel32.dll", SetLastError = true)]
static extern bool GetFileInformationByHandle(Microsoft.Win32.SafeHandles.SafeFileHandle file, out Info info);
[DllImport("kernel32.dll", CharSet = CharSet.Unicode, SetLastError = true)]
static extern uint GetCompressedFileSizeW(string name, out uint high);
[DllImport("advapi32.dll", SetLastError = true)]
static extern bool OpenProcessToken(IntPtr process, uint access, out IntPtr token);
[DllImport("advapi32.dll", CharSet = CharSet.Unicode, SetLastError = true)]
static extern bool LookupPrivilegeValueW(string system, string name, out long id);
[StructLayout(LayoutKind.Sequential, Pack = 4)]
struct Privilege { public uint Count; public long Id; public uint Attributes; }
[DllImport("advapi32.dll", SetLastError = true)]
static extern bool AdjustTokenPrivileges(IntPtr token, bool disableAll, ref Privilege state, uint length, IntPtr previous, IntPtr returned);

// Number of hard links, 0 when the file cannot be read
public static uint Links(string path) {
    // FILE_READ_ATTRIBUTES, share all, OPEN_EXISTING, FILE_FLAG_BACKUP_SEMANTICS | FILE_FLAG_OPEN_REPARSE_POINT
    using (var file = CreateFileW(@"\\?\" + path, 0x80, 7, IntPtr.Zero, 3, 0x02200000, IntPtr.Zero)) {
        Info info;
        if (file.IsInvalid || !GetFileInformationByHandle(file, out info)) return 0;
        return info.Links;
    }
}
// Space the file takes on the disk
public static long Size(string path) {
    uint high; uint low = GetCompressedFileSizeW(@"\\?\" + path, out high);
    if (low == 0xFFFFFFFF && Marshal.GetLastWin32Error() != 0) return 0;
    return ((long)high << 32) + low;
}
// Lets SYSTEM delete files that belong to TrustedInstaller without changing their owner
public static bool EnableRestore() {
    IntPtr token; long id;
    if (!OpenProcessToken(System.Diagnostics.Process.GetCurrentProcess().Handle, 0x28, out token)) return false;
    if (!LookupPrivilegeValueW(null, "SeRestorePrivilege", out id)) return false;
    var state = new Privilege { Count = 1, Id = id, Attributes = 2 };
    return AdjustTokenPrivileges(token, false, ref state, 0, IntPtr.Zero, IntPtr.Zero) && Marshal.GetLastWin32Error() == 0;
}
// Deletes one file. Fails when a program has it open.
public static bool Delete(string path) {
    // DELETE, no sharing, OPEN_EXISTING, FILE_FLAG_DELETE_ON_CLOSE | BACKUP_SEMANTICS | OPEN_REPARSE_POINT
    using (var file = CreateFileW(@"\\?\" + path, 0x00010000, 0, IntPtr.Zero, 3, 0x06200000, IntPtr.Zero)) { return !file.IsInvalid; }
}
'@
}

# Folders that stay whole. Another token than 31bf3856ad364e35 means common controls,
# GDI+, isolation automation or the Visual C++ runtimes: programs load those straight
# from here. The servicing stack and its plug-ins are needed by installers. Windows
# shortens their names in many ways (s..ingstack, s..gstack-boot), so every name that
# starts with s.. stays.
function Get-KeepReason([string]$folder) {
    if ($folder -notmatch '^[^_]+_[^_].*_([0-9a-f]{16})_') { return 'not a component folder' }
    if ($Matches[1] -ne '31bf3856ad364e35') { return 'loaded straight from the store' }
    if ($folder -match 'servic|^[^_]+_microsoft-windows-s\.\.') { return 'servicing stack' }
    return ''
}

# Files in the store that a process, a service or a driver uses right now
function Get-UsedFile {
    $used = New-Object 'System.Collections.Generic.HashSet[string]' ([StringComparer]::OrdinalIgnoreCase)
    foreach ($process in Get-Process) {
        try { foreach ($module in $process.Modules) { if ($module.FileName -like '*\WinSxS\*') { [void]$used.Add($module.FileName) } } } catch { }
    }
    foreach ($key in Get-ChildItem -LiteralPath 'HKLM:\SYSTEM\CurrentControlSet\Services' -ErrorAction SilentlyContinue) {
        $paths = @($key.GetValue('ImagePath')) + (Get-AtomValue "$($key.PSPath)\Parameters" 'ServiceDll')
        foreach ($path in $paths) {
            if ("$path" -match '(?i)\\WinSxS\\.+?\.(exe|dll|sys)') { [void]$used.Add((Join-Path $env:SystemRoot $Matches[0].TrimStart('\'))) }
        }
    }
    # Without the comma PowerShell would unroll an empty set to nothing
    return , $used
}

# Every file below a folder. Links to other folders are not followed, and a folder that
# cannot be read is left out.
function Get-StoreFile([string]$folder) {
    $folders = New-Object 'System.Collections.Generic.Stack[IO.DirectoryInfo]'
    $folders.Push([IO.DirectoryInfo]$folder)
    while ($folders.Count) {
        try {
            foreach ($item in $folders.Pop().EnumerateFileSystemInfos()) {
                if ($item -is [IO.FileInfo]) { $item.FullName }
                elseif (-not ($item.Attributes -band [IO.FileAttributes]::ReparsePoint)) { $folders.Push($item) }
            }
        } catch { }
    }
}

# Returns one object per file with a single link: what happens to it and why
function Get-Candidate([string]$store, $used) {
    foreach ($folder in [IO.Directory]::EnumerateDirectories($store)) {
        $name = Split-Path $folder -Leaf
        $whole = $name -in 'Backup', 'Temp'
        if (-not $whole -and (Get-KeepReason $name)) { continue }
        foreach ($file in Get-StoreFile $folder) {
            $links = [Atom.File]::Links($file)
            if ($links -eq 0 -or (-not $whole -and $links -ne 1)) { continue }
            $reason = if ($whole) { "$name folder" } else { 'single link' }
            $delete = -not $used.Contains($file)
            if (-not $delete) { $reason = 'in use' }
            [pscustomobject]@{ Delete = $delete; Size = [Atom.File]::Size($file); Reason = $reason; Path = $file }
        }
    }
}

# A new try at the next start, up to $maxStarts times
function Register-Trim {
    Register-AtomStartupTask $taskName 'Trim-ComponentStore.ps1', 'Clean-Servicing.ps1' '-Task'
    Set-AtomValue $atomKey 'TrimStarts' 0
    Set-AtomValue $atomKey 'TrimResult' 'waits for the next start' String
}

function Get-FreeSpace { (New-Object IO.DriveInfo ([IO.Path]::GetPathRoot($Store))).AvailableFreeSpace }

if ($Analyze) {
    $files = @(Get-Candidate $Store (Get-UsedFile))
    if ($List) { $files | Export-Csv -LiteralPath $List -NoTypeInformation -Encoding UTF8 }
    else { $files | Sort-Object Size -Descending | Select-Object -First 50 | Format-Table -AutoSize }
    $files | Group-Object Delete, Reason | ForEach-Object {
        '{0,-28} {1,8} files {2,10:N1} MB' -f $_.Name, $_.Count, (($_.Group | Measure-Object Size -Sum).Sum / 1MB)
    }
    return
}

if (-not $Task) {
    # DISM steps of this playbook can leave work for the next start. Then the store must
    # stay complete until Windows has finished it.
    if (Test-AtomServicingPending) {
        Invoke-AtomStep 'Component store: trim after the restart' {
            Register-Trim
            'Windows still has work to finish'
        }
        return
    }
} else {
    # An update that was pending before the playbook is done once these signs are gone.
    # The playbook left its cleanup out for that update, so it is done here, before the trim
    if ((Get-AtomValue $atomKey 'PendingUpdateAtStart') -eq 1) { Set-AtomValue $atomKey 'CleanupLater' 1 }
    Set-AtomValue $atomKey 'PendingUpdateAtStart' 0
    $starts = 1 + (Get-AtomValue $atomKey 'TrimStarts')
    Set-AtomValue $atomKey 'TrimStarts' $starts
    # Quiet twice in a row, one minute apart: servicing can pause between two parts of its work
    $quiet = 0
    for ($i = 0; $i -lt 60 -and $quiet -lt 2; $i++) {
        if ((Test-AtomServicingPending) -or (Get-Process -Name 'TiWorker', 'Dism', 'DismHost' -ErrorAction SilentlyContinue)) { $quiet = 0 } else { $quiet++ }
        if ($quiet -lt 2) { Start-Sleep -Seconds 60 }
    }
    if ($quiet -lt 2) {
        if ($starts -lt $maxStarts) {
            # The task stays and tries again at the next start
            Write-AtomLog 'Component store: trim' 'SKIPPED' "Windows still has work to finish, start $starts of $maxStarts"
        } else {
            Set-AtomValue $atomKey 'TrimResult' "not done, Windows had unfinished work at $maxStarts starts" String
            Write-AtomLog 'Component store: trim' 'FAILED' "Windows had unfinished work at $maxStarts starts, given up"
            Unregister-AtomStartupTask $taskName
        }
        return
    }
    if ((Get-AtomValue $atomKey 'CleanupLater') -eq 1) {
        & (Join-Path $PSScriptRoot 'Clean-Servicing.ps1') -Step All
        Set-AtomValue $atomKey 'CleanupLater' 0
        if (Test-AtomServicingPending) {
            Write-AtomLog 'Component store: trim' 'SKIPPED' 'the cleanup needs one more restart'
            return
        }
    }
}

Invoke-AtomStep 'Component store: trim' {
    if (-not [Atom.File]::EnableRestore()) { throw 'missing rights' }
    # Holds files in the store open. Nothing may service Windows during the trim.
    Set-AtomValue $atomKey 'TrimResult' 'started, not finished' String
    Stop-AtomService 'TrustedInstaller'
    # TiWorker ends a little later than the service
    for ($i = 0; $i -lt 30 -and (Get-Process -Name 'TiWorker' -ErrorAction SilentlyContinue); $i++) { Start-Sleep -Seconds 2 }
    if (Get-Process -Name 'TiWorker', 'Dism', 'DismHost' -ErrorAction SilentlyContinue) { throw 'Windows servicing is running' }
    # Windows cleans the store by itself when the PC is idle
    Get-ScheduledTask -TaskPath '\Microsoft\Windows\Servicing\' -TaskName 'StartComponentCleanup' -ErrorAction SilentlyContinue | Disable-ScheduledTask -ErrorAction SilentlyContinue | Out-Null
    # Written first, so it is there even when the power fails during the trim
    Set-AtomValue $atomKey 'StoreTrimmed' (Get-AtomValue 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion' 'InstallDate')
    $before = Get-FreeSpace
    # Copy of the last update, needed only to uninstall it, and the base image of Windows
    # Sandbox. Its second name is in the store, so it goes before the list is made.
    $extra = @('servicing\LCU', 'Containers' | Where-Object { -not (Remove-AtomPath (Join-Path (Split-Path $Store -Parent) $_) -TakeOwnership) })
    if ($extra) { Write-AtomLog 'Component store: extra folders' 'INFO' "not complete: $($extra -join ', ')" }
    $files = @(Get-Candidate $Store (Get-UsedFile) | Where-Object { $_.Delete })
    $count = 0
    foreach ($file in $files) { if ([Atom.File]::Delete($file.Path)) { $count++ } }
    $freed = [math]::Round(((Get-FreeSpace) - $before) / 1GB, 2)
    Set-AtomValue $atomKey 'TrimResult' "$count of $($files.Count) files deleted, $freed GB freed" String
    "$count of $($files.Count) files deleted, $freed GB freed"
}

# Windows servicing can stay busy for a while. Then the next start tries again.
if ($Task) {
    if ((Test-AtomStoreTrimmed) -or $starts -ge $maxStarts) { Unregister-AtomStartupTask $taskName }
} elseif (-not (Test-AtomStoreTrimmed)) {
    Invoke-AtomStep 'Component store: trim after the restart' { Register-Trim }
}
