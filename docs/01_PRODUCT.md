# Atom Playbook: product

Applies to version `0.1.2`.

This page describes the current source, which is version `0.1.2` ([VERIFICATION](releases/0.1.2/VERIFICATION.md)). Effects are read from the code. This version was not run on a live Windows; the release records say what was checked and how.

## 1. Problem and concept

Windows ships with apps, background services and settings that a gaming or low-resource PC does not need. They use disk space, processes and RAM.

AtomOS is an [AME Wizard](https://ameliorated.io) playbook that removes them and applies latency settings. You pick one of three profiles and a few options. The playbook name is `AtomOS`. The wizard title is `Atom Playbook`.

## 2. Deliverables and output locations

| Deliverable | Location |
|---|---|
| Playbook package | `AtomPlayBookv0.1.2.apbx` in the repository root. Not stored in git |
| Toolkit on the target PC | `Desktop\PostInstall` |
| Installation report | `C:\AtomOS-Report.txt` |
| Timer program (Tiny, Lite) | `C:\Windows\Atom\SetTimerResolution.exe` |
| Logon task (Tiny, Lite) | `\Atom\Atom-TimerResolution` |
| Step log | `C:\Windows\Atom\Logs\playbook.log` |
| Backup of service start types and device settings | `C:\Windows\Atom\Backup` |
| Playbook state and wizard choices | `HKLM\SOFTWARE\Project Atom` |

## 3. Locked rules

Rules that must stay true. Changing one needs the owner's approval.

| ID | Rule | Enforced by |
|---|---|---|
| L1 | Nothing during installation opens a popup or waits for a click | `tools\check-options.ps1` (Edge uninstall switches), `Executables\Install-Browser.ps1` |
| L2 | Anti-cheat games stay supported on Lite and Standard with Keep Defender. Virtualization-based security and Memory Integrity are turned off only on Tiny | Profile conditions in `13-defender.yml` and `23-tuned.yml`; `Restore-AntiCheat.ps1` |
| L3 | `0.1.2` applies over any earlier AtomOS version (`0.0.9`, `0.1.0`, `0.1.1`). It first puts back the settings that earlier versions changed, then applies the chosen profile, so the result is the same as on a new install. Removed apps, deleted files and deleted services do not come back | `playbook.conf` (`UpgradableFrom`), `Restore-Defaults.ps1`, `Restore-AntiCheat.ps1` |
| L4 | Every wizard option works | `tools\check-options.ps1` (option names, page limits, task references). Behaviour needs a test install |
| L5 | App Installer (winget) is not removed | No removal pattern matches it; `70-final.yml` registers it again if missing |
| L6 | EXE and MSI installers keep working on Tiny | `18-updates.yml` leaves Windows Installer, the modules installer and cryptographic services |
| L7 | Tiny always removes Defender, the Store and Xbox. Windows Update and the Store servers are blocked on Tiny only | `Configuration\main.yml`, `18-updates.yml`, `Block-WindowsUpdate.ps1` |
| L8 | Edge is removed on every profile, even when the browser choice is None | `Configuration\main.yml` |
| L9 | These are intended: OneDrive removal including each user's folder and its files on every profile, restore point removal on Tiny and Lite, the component trim and the missing paging file and recovery environment on Tiny, and the limited scope of Standard | `Remove-OneDrive.ps1`, `CLEANUP.ps1`, `24-shrink.yml`, `Set-TinyStorage.ps1` |
| L10 | The playbook does not install AtomToolBox | `60-postinstall.yml` |
| L11 | When Windows Search is kept, every service and Windows part Start search needs is kept or turned on | `Configuration\Tasks\31-search.yml`, `30-toggles.yml` |

L1 to L3, L9 and L11 record owner statements of 2026-12-01 and 2026-12-02. L3, L7 and L9 were updated on 2026-12-22.

## 4. Profiles, modes and tiers

| Name | For | Difference |
|---|---|---|
| Tiny | A dedicated gaming or minimal PC where Windows features and recovery do not matter. Not for Valorant, FACEIT, WSL, Docker or Hyper-V | Maximum removal. No Defender, Store, Windows Update, paging file or recovery environment |
| Lite (default, recommended in the wizard) | A daily gaming PC that should still update | Low background load and latency settings. Windows Update deferred. Recovery environment kept |
| Standard | A normal Windows without telemetry and ads | Everyday apps, services, notifications, recovery, elevation prompts and Windows Update stay as Windows sets them |

Every row of the difference between profiles: [PROFILE_COMPARISON](reference/PROFILE_COMPARISON.md).

### 4.1 What every profile does

- Turns off the telemetry services, 18 telemetry tasks and the telemetry traces that start with Windows.
- Removes promoted apps, widgets, Mail and Calendar, People, Skype, the Office hub, Solitaire, Copilot and Recall packages. Tiny and Lite also remove Teams, the new Outlook, Spotify and Disney+.
- Removes OneDrive, with each user's OneDrive folder, and Microsoft Edge. WebView2 stays, because many apps draw their windows with it. Favorites and passwords saved in Edge are deleted on Tiny. On Lite and Standard the files stay on the disk. Edge can lock the passwords so that no other program reads them: export them first. A yearly Windows update can bring Edge back on Lite and Standard.
- Applies privacy settings: no advertising ID, suggestions, activity history, web search in Start or AI data collection. Location is off as a normal setting.
- Applies performance basics: fewer visual effects (this also clears "Underline access keys"), F1 help blocked, no mouse acceleration, fastest key repeat. Tiny and Lite also shorten the double-click and hover times, show only a frame while a window is dragged, and stop the Sticky Keys, Filter Keys and Toggle Keys questions. If you use one of those three, switch it on again in Settings.
- Hides widgets, chat, Task View and Copilot in the taskbar, shows file extensions and hidden files, switches to dark mode, restores the classic Windows 11 right-click menu.
- Stops automatic drive encryption. A drive that is already encrypted stays encrypted.
- Replaces the wallpaper and lock screen picture.
- Deletes temporary files and caches, writes the report, and copies the post-install toolkit to the Desktop.

### 4.2 Tiny

| Area | Change |
| --- | --- |
| Removed | Defender (with driver entries and program folders), Microsoft Store, Xbox, Game Bar, WordPad, IE mode, PowerShell ISE, face sign-in |
| Windows Update | Removed permanently: services and tasks deleted, update programs blocked, settings page hidden, update and Store servers blocked in the hosts file. Windows Installer, DISM and background transfer stay |
| Services | 152 services set or removed with every option unticked, including VPN, sensors, Remote Desktop, phone, smart cards, time sync, fingerprint and backup services |
| Security | Virtualization-based security, Memory Integrity, driver blocklist, SEHOP, XFG and Spectre/Meltdown mitigations off. The password field stays on the sign-in screen next to a PIN |
| Hypervisor | Off |
| Memory and disk | SysMain off (so no memory compression or page combining), no paging file, no crash dumps, no hibernation, CompactOS plus LZX compression, component store cleaned and trimmed, saved updates and the Windows Sandbox image deleted, Storage Sense off |
| Recovery | Recovery environment switched off and its image deleted, System Restore off |
| Display | Legacy exclusive fullscreen preferred |
| Latency stack | All of it (§4.5) |

Files that Windows reads before its file system driver is up keep the CompactOS format, because LZX there can stop Windows from starting.

### 4.3 Lite

| Area | Change |
| --- | --- |
| Removed apps | The promoted apps, and Photos, Calculator, Camera, Snipping Tool, Paint, Terminal, media players and codecs |
| Services | 28 changed with every option ticked, 47 with every option unticked. Services that are Manual in Windows stay Manual: time sync, Windows Hello, VPN, backup, phone file transfer |
| Latency stack | The Lite part of it (§4.5) |
| Windows Update | Notifies before downloading, no forced restart, feature updates deferred 365 days, quality updates 7 days, no driver updates, no update sharing with other PCs. Notifications are off, so open Windows Update yourself about once a month. |
| Notifications | Off |
| Recovery | Recovery environment kept. System Restore off and restore points deleted. Hibernation off on desktops, kept on laptops |
| Diagnostics | Small crash dumps, no automatic restart after a blue screen. The weekly fault search and speed rating are off |
| Screenshots | The Print Screen key copies the screen, because Snipping Tool is removed |
| Security | Silent elevation prompts. Virtualization-based security and Memory Integrity left to Windows |
| Disk | CompactOS, reserved storage off, optional parts removed, component store cleaned and reset: installed updates can no longer be uninstalled |
| Game Bar | Background recording off when the Store and Xbox are kept |
| Defender | When kept, scheduled scans are limited to about 25% CPU |
| Network | Windows default socket buffers, 4 connection attempts and CUBIC congestion control (Tiny: 2 attempts, CTCP) |
| Games | Game Mode on. Windows 11: optimizations for windowed games and variable refresh rate on |

### 4.4 Standard

| Area | Change |
| --- | --- |
| Kept apps | Photos, Calculator, Camera, Snipping Tool, Paint, Terminal, media players and codecs, clock, notes |
| Services | Only the telemetry, push routing and shop demo services are turned off. The services that search needs are set to their Windows start type |
| Kept functions | Notifications, clipboard history, Windows Hello, Bluetooth, printing, search, VPN, folder sharing, Remote Desktop, mobile hotspot |
| Elevation prompts | Windows default prompt on the secure desktop |
| Recovery | Recovery environment, System Restore and existing restore points kept. A restore point is made before the first change, when Windows allows it |
| Windows Update | Windows default. Downloads come from Microsoft only |
| Defender | When kept, scheduled scans are limited to about 25% CPU |
| Games, input and network | The same Game Mode, windowed games, input queue and network settings as Lite |
| Disk | Temporary files and caches only. Reserved storage, update history, event logs and `Windows.old` stay |

Standard does not run the latency stack, the timer program or compression, and changes no power settings.

### 4.5 The latency stack (Tiny and Lite)

| Group | What it does |
| --- | --- |
| Timer | A 0.5 ms system timer program starts at logon (Tiny on every Windows, Lite on Windows 11, there not on battery; after that it is back at the next sign-in). Windows 11 is told to honour timer requests globally |
| Scheduler | Multimedia scheduler favours games, network throttling off, services grouped into fewer processes. The Xbox services keep their own process on Lite |
| Memory | Kernel stays pageable, large file cache off, identical memory pages combined (Lite) |
| Power | CPU cores stay unparked when plugged in, except on Ryzen X3D with two chiplets, where the AMD driver needs parking. PCI Express, USB and SATA power saving off on Tiny, and on Lite only on desktops. NVMe idle states, power throttling and Modern Standby off on Tiny only. On desktops the screen and system never sleep |
| Graphics | Hardware accelerated GPU scheduling on |
| Network | Interrupt moderation and energy saving off on wired adapters (Lite: only on desktops). Wi-Fi keeps the defaults of its driver |
| Fewer processes | Phone and nearby share, folder sharing from this PC, notification, health and AI services off. Night light needs one of them and works only when search is ticked. Task Manager and Settings show no network use per app. Tiny also turns off the built-in VPN |

"Desktop" means that the case type of the PC is not a laptop and, when the case type is unknown, that no battery is present.

### 4.6 Upgrading from 0.0.9, 0.1.0 or 0.1.1

`0.1.2` can be applied on top of any earlier version (`UpgradableFrom` = `any`), also with another profile.

1. The start type of every service is saved in `C:\Windows\Atom\Backup`.
2. Settings, services, tasks and boot options that an earlier version changed go back to the Windows values. An entry is touched only while it still holds what AtomOS wrote, so your own later changes stay. The start types of services at the end of each run are saved too, for the same reason. Two exceptions: the services that search needs are always set when search is kept, and a setting that you gave the same value as an earlier AtomOS goes back to the Windows value.
3. The chosen profile is applied.

| Does not come back | Why |
| --- | --- |
| Removed apps | Their packages are gone. Install them from the Store, if this PC still has it |
| Store and Xbox after Tiny or Remove | Keep does not bring them back. This needs a repair install or a new install |
| Optional Windows parts, taskbar pins and Start menu folders | They were deleted. Optional parts can be added in Settings, not after Tiny |
| Windows Update and Defender after Tiny or Remove Defender | Their services were deleted. This needs a repair install |
| OneDrive files, `Windows.old`, restore points, recovery image | They were deleted |
| Compression, after a change to Standard | Unpacking needs several GB. Use `7 Reverts & Fixes\Hardware\Memory\Revert Compact OS.bat` |
| Reserved storage, after a change to Standard | Optional. As administrator: `DISM /Online /Set-ReservedStorageState /State:Enabled` |

A PC that ran Tiny should be reinstalled before you use it for anti-cheat games.

## 5. Options and their effects

| Option | Values | Default | Exact effect | Can be undone |
|---|---|---|---|---|
| Profile (page 1) | Tiny, Lite, Standard | Lite | §4 | No. A Windows reinstall is the only complete way back |
| Browser (page 2) | None, Brave, Firefox, Chrome | Brave | Silent install with winget, then the vendor installer. If both fail, the installer is put on the Desktop. Edge is removed in every case | Yes, uninstall the browser |
| Bluetooth (page 3) | Ticked, unticked | Unticked | Unticked on Tiny and Lite: Bluetooth services and drivers disabled. Tiny also disables the pairing window, which wireless displays use too, and the radio switch | Yes (§7.2) |
| Printing (page 3) | Ticked, unticked | Unticked | Unticked on Tiny and Lite: spooler, scan, print and printer setup services disabled. Print to PDF stops too | Yes (§7.2) |
| Windows Search (page 3) | Ticked, unticked | Unticked | Unticked on Tiny and Lite: search service disabled, search app packages removed, Windows 11 search host blocked, Store apps stopped from running in the background. Ticked, and always on Standard: the services that search needs (contact and user data, connected devices, push notifications, account sign-in) get their Windows start type, the Windows parts next to search stay, web results are off, and the taskbar shows the search icon. Night light works on Lite only when search is ticked | Partly. Removed packages are not restored |
| Store and Xbox (page 4) | Keep, Remove | Keep | See below. Tiny always removes them | Partly. Services and policies can be put back. Removed packages are not verified as restorable |
| Defender (page 5) | Keep, Remove | Keep | Remove deletes Defender services, driver service entries, tasks, SmartScreen and the Security app. Tiny always removes Defender | No. Needs a repair install |

| Choice | Detail |
| --- | --- |
| Page 3 on Standard | Bluetooth, printing and search are kept whatever you choose |
| Device setup service (`DsmSvc`) | Disabled on Tiny only, when both Bluetooth and Printing are unticked |
| Keep Store and Xbox | Store, Xbox apps and Game Bar stay. Lite turns off background recording |
| Remove Store and Xbox | Removes the Store, Xbox apps, Game Bar and game capture, and disables the Xbox services. Tiny also turns off Game Mode and the account sign-in service, so Microsoft account sign-in inside apps stops working there |
| Keep Defender | Defender, SmartScreen and the Security app stay (Lite, Standard). Switch the protection toggles back on after installation |

## 6. Screens and flow

1. AME Wizard checks the requirements: internet, Windows Security protection toggles off, no third-party antivirus, plugged in.
2. Page 1: profile. The top line reads "Pick Lite unless you know you need Tiny."
3. Page 2: browser. The page is set to check for an existing default browser (`CheckDefaultBrowser`). How the wizard acts on it is not verified.
4. Page 3: features to keep.
5. Page 4: Store and Xbox.
6. Page 5: Defender.
7. Progress screen with status messages. The estimate in `playbook.conf` is 60 minutes.
8. The PC restarts.

Each script step writes one line to `C:\Windows\Atom\Logs\playbook.log`.

| State | Meaning |
|---|---|
| `RUNNING` | Not applicable: only the end of a step is logged. The wizard shows progress text |
| `OK` | The step ended without an error |
| `SKIP` | Logged as `SKIPPED`: there was nothing to do, or an update waits for a restart. The reason is in the line |
| `FAIL` | Logged as `FAILED` with the error text, and repeated in the report |
| `TIMEOUT` | Not a state of its own: a program that passes its time limit is stopped and logged as `FAILED` |

Registry values, services, tasks and apps that are set directly by a task file are not in the log. The report compares them with what is there at the end.

## 7. Reports, state and undo

| What | Where | How to undo |
|---|---|---|
| Installation report | `C:\AtomOS-Report.txt` | Delete the file |
| Step log | `C:\Windows\Atom\Logs\playbook.log` | Delete the file |
| State keys | `HKLM\SOFTWARE\Project Atom` | Not needed |
| Service start types | `C:\Windows\Atom\Backup\services-<date>.csv` | Used by the restore script below |
| Changes to Windows | Registry, services, tasks, files | No full uninstall. Revert scripts below, or reinstall Windows. Standard also has a restore point |

### 7.1 Report lines

| Line | Meaning |
| --- | --- |
| `Generated`, `Windows`, `Options` | Time, Windows edition and build, and what was chosen in the wizard |
| `Free space` | Free space now and at the start |
| `Reserved storage` | What Windows answers after the change, or `not changed` |
| `Paging file`, `Hibernation`, `Recovery` | State of the paging file, hibernation and the recovery environment |
| `CompactOS` | Answer of Windows, in the language of Windows |
| `Windows Update`, `Edge`, `WebView2`, `App Installer` | Whether they are present |
| `Browser`, `Search`, `0.5 ms timer` | Result of the browser installation, and whether search and the timer are on |
| `Processes`, `Services running` | Counts at the end of the installation, before the restart |
| `Network adapter` | Name and driver version |
| `FAILED STEPS` | Every step that failed in this run, with the error text |
| `PLANNED AND ACTUAL` | Settings, services, tasks and apps that differ from what the profile asked for |

### 7.2 Revert scripts

Everything is under `PostInstall\7 Reverts & Fixes` on the Desktop.

| Script or folder | Restores |
| --- | --- |
| `System\Services\Restore Service Start Types from Backup.bat` | Every service and driver that still exists, to the start type in the oldest backup. After an upgrade from a version before `0.1.2`, that is the state of the earlier version |
| `ToolBox\Bluetooth`, `ToolBox\Printing`, `ToolBox\VPN` | One function |
| `ToolBox\Notifications`, `ToolBox\Background Apps` | Notifications; background apps |
| `ToolBox\Search Indexing`, `Privacy\Cortana and Search` | Search service and search settings |
| `ToolBox\Store` | Store services and policies, not the app |
| `ToolBox\System Restore`, `Start\Revert Disable Windows Hibernation.bat` | System Restore; hibernation |
| `Fixes\Network`, `Fixes\Services` | Network icon and Wi-Fi; clipboard, location, phone, printer |
| `Hardware\Memory\Revert Compact OS.bat` | Turns CompactOS off |
| `Advanced\Revert 0.5ms Timer.reg` | The system-wide timer value. The timer program itself is the task `\Atom\Atom-TimerResolution`, which can be switched off in Task Scheduler |

The paging file script is in `PostInstall\0 Start`. No script restores removed apps, Defender, Edge, Windows Update on Tiny, deleted files or the trimmed component store.

## 8. Access and licensing

The source is under the MIT licence ([LICENSE](../LICENSE)). The playbook has no account, key or licence check.

The `.apbx` is a zip archive with the standard AME playbook password, a public convention set in `tools\build_apbx.ps1`. With it you can open the package and read every file before you run it.

The project is not affiliated with Microsoft or Ameliorated LLC. Windows is a trademark of Microsoft Corporation. Credits: AME Wizard, 7-Zip and AtomToolBox.
