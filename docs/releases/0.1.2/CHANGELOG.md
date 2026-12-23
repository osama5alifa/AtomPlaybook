# Atom Playbook 0.1.2: full changes

Replaces `0.1.1`. The short list is in the [main changelog](../../../CHANGELOG.md). Reasons and sources: [AUDIT_REPORT](AUDIT_REPORT.md).

## 1. Steps that never ran

- AME Wizard starts inline PowerShell as `powershell -C "<command>"` and escapes nothing. A command with a double quote therefore ends early.
- 24 of the 44 inline steps of `0.1.1` were broken this way. All of them are scripts in `Executables\` now, started with `-File`. Three short inline steps are left, without double quotes.
- `tools\check-options.ps1` builds the command the way AME does and parses it. A broken step stops the build.

## 2. Log, report, backup and upgrade

- `Atom-Common.ps1`: one function runs a step, catches its error and writes a line to `C:\Windows\Atom\Logs\playbook.log`.
- `Write-Report.ps1`: reads the task files, works out what the chosen profile asked for, and lists every difference.
- `Save-State.ps1`: facts about the PC, service backup as `.csv` and `.reg`, restore point on Standard.
- `Restore-Defaults.ps1` and `.csv`: 456 values, keys and services that earlier versions wrote, with the Windows value. An entry is changed only while it still holds the old AtomOS value.
- The last cleanup empties `TEMP` only when the folder is named `Temp` or `Tmp`. It can point to a drive or folder with files of the user.
- Deleting a folder with changed permissions no longer follows links to other folders.
- The first step has `handleExitCodes: {'!0': Halt}`. When group policy refuses scripts, nothing is changed.
- Every program that a script starts has a time limit, except `DISM`, CompactOS and LZX, which are never stopped halfway.
- Wizard choices are stored under `HKLM\SOFTWARE\Project Atom\Options`.

## 3. Services

| Turned off or removed | 0.1.1 | 0.1.2 |
| --- | --- | --- |
| Tiny, every option unticked | 164 | 146 |
| Lite, Bluetooth, printing and search ticked | 96 | 17 |
| Lite, every option unticked | 132 | 46 |
| Standard | 86 | 4 |

Counted with `tools\simulate.js` for build 26100, with the Store and Defender kept on Lite and Standard.

## 4. Tiny

- `Trim-ComponentStore.ps1` replaces the old trim, which chose folders by a name pattern. It deletes only files with a single hard link, keeps servicing parts and side-by-side assemblies, and waits for the next start while servicing work is pending.
- The trim also deletes `servicing\LCU` (copy of the last update) and the base image of Windows Sandbox.
- `Compress-System.ps1`: LZX on Windows, Program Files and ProgramData, without the files that Windows reads before its file system driver is up. Program folders above 10 GB or with a link to another folder are left out. No new folder is started after 90 minutes.
- `Set-TinyStorage.ps1`: the paging file is deleted at the next start and checked once after it. The recovery image is deleted only after Windows reports that recovery is off.
- `Block-WindowsUpdate.ps1`: update and Store servers in a marked block of the hosts file. `ctldl.windowsupdate.com` stays reachable, because Windows gets root certificates from it.
- When an update waited at the start, the cleanup is done at a later start, before the trim. A trim that finds Windows busy is tried again, up to 5 starts.
- The fixed 16 KB socket buffers are gone. The sign-in screen always offers the password next to a PIN.
- The trim turns off the task `StartComponentCleanup`, which would work on the trimmed store.
- No `DISM` after the trim, also not when the playbook runs again on the same Windows. Scheduled tasks are disabled instead of deleted.
- Edge: the program folder is blocked and two of its servers are in the hosts file. Lite and Standard take both out.

## 5. Lite

- Component cleanup and removal of optional parts in `Clean-Servicing.ps1`. Face sign-in stays.
- Power saving of PCI Express, USB, SATA and wired adapters: off on desktops only. Old values are saved and put back on laptops.
- The tray icon of Windows Security does not start. The protection stays on.
- `Ndu` (network use per app) and `webthreatdefusersvc` (watches where the Windows password is typed) are off. `AppXSvc` is Manual.
- The Print Screen key copies the screen (Tiny too), because Snipping Tool is removed.
- `WpnUserService` stays on in Windows 10, because "Network & Internet" in Settings needs it (Tiny too).
- The 0.5 ms timer does not run on battery. Core parking is left alone on Ryzen X3D with two chiplets (Tiny too).
- Without Xbox, three link types of Game Bar get a silent answer, so no window opens over a game (Tiny too).
- The compatibility check of Windows (`CompatTelRunner`, its two tasks and `InventorySvc`) stays on, because Windows Update needs its result to offer a new Windows version (Standard too).
- `AppData\Local\Microsoft\Edge\User Data` stays (Standard too).
- The weekly fault search, the speed rating and the clean-up of shop demo files are off (Tiny too).
- Hibernation off on desktops only. Small crash dumps.
- Xbox services run in their own process when the Store and Xbox are kept.
- Removed: `disabledynamictick`, longer graphics driver timeouts and higher priority for shell processes. Microsoft describes the first two as debugging settings.

## 6. Standard

- App list reduced from 108 to 36 name patterns.
- Cleanup deletes temporary files and caches only. The Windows Update folder is not reset.
- Services keep their Windows start type.
- The 0.5 ms timer of an earlier Tiny or Lite is taken out, and core parking and the screen and sleep timeouts are put back.

## 7. Edge, OneDrive, search and browser

- The entry of the browser in Edge Update is deleted.
- WebView2 stays on every profile. Lite and Standard keep Edge Update for its security updates, and policies stop it from installing Edge.
- The hosts file blocks two servers of the browser on Tiny only. The earlier list also held Windows Update and telemetry servers.
- Lite and Standard delete an empty Edge folder. Windows updates fail with `0x800f0922` when they find one ([Microsoft Q&A](https://learn.microsoft.com/en-us/answers/questions/438288/upgrade-to-20h2-fails-due-to-microsoftedgestandalo)).
- `Remove-OneDrive.ps1`: Desktop, Documents and Pictures point to the user folder again before the OneDrive folder is deleted. An error for one user does not leave out the others.
- Start menu shortcuts stay when their path has letters that the shortcut tool of Windows cannot read, for example Arabic on an English Windows.
- Browser: if winget and the vendor installer both fail, the installer is put on the Desktop.

## 8. Toolkit and tools

- 23 errors in `PostInstall` fixed, and `Restore Service Start Types from Backup.bat` added.
- Four AMD files no longer turn off the thermal protection of the graphics card.
- Two scripts that nothing used are gone: `APPX-REMOVER.ps1` and `WALLPAPER.bat`.
- `read-tasks.js`, `simulate.js` and `make-reference.js` added. The last one also writes `docs\reference\SETTINGS.md`. `check-options.ps1` uses the YAML parser and the AME quoting rules.

## 9. Version

- `playbook.conf` and `Configuration\main.yml`: 0.1.2. 994 actions, 9 supported builds.
