# Atom Playbook: architecture and core

Applies to version `0.1.2`.

This page describes the current source, which is version `0.1.2` ([VERIFICATION](releases/0.1.2/VERIFICATION.md)). Behaviour is read from the code. This version was not run on a live Windows; the release records say what was checked and how.

## 1. Module layout

| Module | Path | Job | Depends on |
|---|---|---|---|
| Manifest | `playbook.conf` | Name, version, supported builds, requirements, wizard pages | `Images\` |
| Entry file | `Configuration\main.yml` | Records state, stops processes, runs the task files and applies profile conditions | `playbook.conf` option names |
| Task files (25) | `Configuration\Tasks\*.yml` | Services, registry values, app removal, scheduled tasks, commands | `Executables\`, `PostInstall\` |
| Scripts (23) | `Executables\*.ps1` | Everything that needs more than one line of PowerShell (§4.2). `Atom-Common.ps1` holds the shared functions: log, options, laptop check, safe delete, hosts file | Windows PowerShell |
| Toolkit | `PostInstall\` | Manual tools copied to the Desktop. Source of the timer program | none |
| Images | `Images\`, `playbook.png` | Browser icons and wallpaper; the 256 pixel picture that AME Wizard shows | none |
| Checks and build | `tools\` | Static check, simulation, reference tables, packaging, service report | Node.js (check), 7-Zip (build) |

AME Wizard runs the actions with TrustedInstaller rights unless an action says otherwise. `60-postinstall.yml` asks for `Admin`. Some actions run as the signed-in user with elevation (`runas: currentUserElevated`).

## 2. Startup sequence

1. AME Wizard reads `playbook.conf`, checks the supported build and the requirements, and shows the five pages.
2. `Save-State.ps1` writes `PreviousInstall`, `PreviousProfile`, `FreeMBAtStart`, `DetectedBuild`, `DetectedVersion`, `DetectedCaption` and `PendingUpdateAtStart` under `HKLM\SOFTWARE\Project Atom`. `PendingUpdateAtStart` is `1` when Windows was already waiting for a restart to finish an update.
3. `main.yml` writes each wizard choice as a value under `HKLM\SOFTWARE\Project Atom\Options`, so the scripts can read it.
4. The start type of every service and driver is saved. Standard also makes a restore point.
5. On an upgrade, `Restore-Defaults.ps1` puts back what an earlier version changed.
6. `main.yml` stops Explorer, search, shell, widget, Edge and OneDrive processes to release locks.
7. The task files run in the order below.
8. `70-final.yml` cleans up, writes the report, restarts Explorer and clears the temporary folders. The PC restarts when the playbook finishes.

| Step | Task file | Runs for |
| --- | --- | --- |
| 1 | `10-services` | all profiles |
| 2 | `11-appx` | all profiles |
| 3 | `14-privacy` | all profiles |
| 4 | `15-performance` | all profiles |
| 5 | `12-store-xbox` | Tiny, or Remove Store and Xbox |
| 6 | `13-defender` | Tiny, or Remove Defender |
| 7 | `23-tuned` | Tiny, Lite |
| 8 | `20-tiny`, `21-light` or `22-standard` | the chosen profile |
| 9 | `25-anticheat` | Lite or Standard with Keep Defender |
| 10 | `30-toggles` | Tiny, Lite |
| 11 | `31-search` | Tiny or Lite with Search ticked; Standard |
| 12 | `16-ui` | all profiles |
| 13 | `17-edge` | all profiles |
| 14 | `18-updates` | Tiny (condition at the top of the file) |
| 15 | `19-wallpaper` | all profiles |
| 16 | `24-shrink` | Tiny |
| 17 | `40-networking`, `41-gaming` | all profiles |
| 18 | `42-timer` | Tiny, Lite |
| 19 | `50-browser` | when a browser is chosen |
| 20 | `60-postinstall` | all profiles |
| 21 | `72-compact` | Tiny, Lite |
| 22 | `70-final` | all profiles |

`72-compact` runs before `70-final`, because clearing the temporary folders is the last step: AME runs the playbook from `%TEMP%`. The playbook's own folder and the one of AME Wizard are kept.

On Tiny no step may use `DISM` after `24-shrink`, because the component store is trimmed there. A later run on the same Windows skips every `DISM` step for the same reason, also with another profile.

## 3. Data, configs and assets

| Item | Path | Format | Validated by |
|---|---|---|---|
| Manifest | `playbook.conf` | XML | `tools\check-options.ps1`: XML, page limits, defaults, images |
| Actions | `Configuration\*.yml` | YAML with AME tags | Same check with a real YAML parser: option names, task paths, script names, one-line syntax, inline PowerShell the way AME passes it on |
| Scripts | `Executables\`, `PostInstall\`, `tools\` | `.ps1`, `.bat`, `.cmd`, `.reg` | Same check: PowerShell parse, line endings, `.reg` headers |
| Wizard images | `Images\*.png` | PNG | Same check: file exists |
| Wallpaper source | `Images\img0.png` | PNG | Not checked |
| Values earlier versions wrote | `Executables\Restore-Defaults.csv` | CSV: registry value or service, old AtomOS value, Windows value | Not checked |
| Service backup (run time) | `C:\Windows\Atom\Backup\services-<date>.csv` and `.reg` | CSV, REG | Not checked |

## 4. Execution pipeline

Counts cover `main.yml` and the task files on 2026-12-22.

| Step type | What it does | Severity | Timeout | Cleanup |
|---|---|---|---|---|
| `!registryValue` (343) | Writes or deletes a registry value | Compared in the report | None | None |
| `!appx` (221) | Removes packages or clears their cache | Compared in the report | None | None |
| `!service` (192) | Changes startup type or deletes a service | Compared in the report | None | None |
| `!run` (70) | Starts a program or script | Scripts write to the log | In the script, or on the step for `powercfg`, `bcdedit`, `netsh`, `sc` and `gpupdate` | None |
| `!registryKey` (72) | Adds or deletes a key | Errors ignored | None | None |
| `!scheduledTask` (42) | Disables or deletes a task | Compared in the report | None | None |
| `!taskKill` (37) | Stops processes | Errors ignored | None | None |
| `!cmd` (5) | Runs a command line | Errors ignored | On the step | None |
| `!powerShell` (3) | Runs inline PowerShell | Errors ignored | None | None |
| `!status` | Shows progress text | Not applicable | None | None |
| `!task` | Runs another task file | Not applicable | None | None |

Every wait has a limit, except `DISM`, the component store trim and LZX: stopped halfway, those can damage Windows. LZX starts no new folder after 90 minutes.

Every action sets `errorAction: Ignore`: something that does not exist on your build must not stop the installation. What failed is in the log and the report.

AME puts inline PowerShell between double quotes and escapes nothing. An inline command that contains a double quote therefore breaks. Longer PowerShell lives in `Executables\` and is called with `-File`.

### 4.1 `CLEANUP.ps1`

| Step | Standard | Lite | Tiny |
| --- | --- | --- | --- |
| Disk Cleanup, 10 minutes at most | Caches, temporary files, crash dumps | Also driver packages and setup files | Same as Lite |
| Folders | Kernel reports, error reports, update downloads | Also setup logs, `System32\LogFiles`, network usage data, `Windows\Logs`, `CbsTemp` | Same as Lite |
| `Windows.old`, `$Windows.~BT`, `$Windows.~WS`, `$WinREAgent` | stay | deleted | deleted |
| `Installer\$PatchCache$`, Delivery Optimization cache | stays | stays | deleted |
| Restore points of the Windows drive | stay | deleted | deleted |
| First 100 event logs | stay | cleared | cleared |
| Last-access times and short file names (NTFS) | unchanged | off | off |
| Component store | unchanged | `Clean-Servicing.ps1` | done earlier, in `24-shrink` |
| `Windows\Temp`, `SystemTemp`, `%TEMP%` | cleared last | cleared last | cleared last |

The installer package cache (`ProgramData\Package Cache`) stays on every profile, because programs need it to repair or uninstall themselves.

When `PendingUpdateAtStart` is `1`, the update folders, logs and upgrade folders stay, and the component cleanup and the capability removal are skipped. Those files are needed to finish the update at the next restart. `DISM` is never stopped: cut off halfway it can leave a Windows that does not start.

### 4.2 Other scripts

| Script | Run by | What it does |
| --- | --- | --- |
| `Save-State.ps1` | `main.yml`, `70-final` | Facts about the PC, service backup, restore point (Standard). Last: start types after the changes, so that a later run knows what the user changed. The playbook stops when the first call fails |
| `Restore-Defaults.ps1` | `main.yml` | Upgrades only: puts back the values, services, tasks and boot options in `Restore-Defaults.csv`, while they still hold what AtomOS wrote |
| `Clean-Servicing.ps1` | `10-services`, `13-defender`, `24-shrink`, `CLEANUP.ps1` | Reserved storage off, optional parts removed, component store cleaned with `/ResetBase` before and, when Windows waits for no restart, after that, feature with the Defender definitions off. Does nothing on a Windows that an earlier Tiny has trimmed (`StoreTrimmed`) |
| `Trim-ComponentStore.ps1` | `24-shrink` | Tiny: deletes files that only the component store holds (§6), saved updates in `servicing\LCU`, and the base image of Windows Sandbox. Turns off the cleanup task of Windows. When Windows is busy it tries again at the next starts, 5 at most. `-Analyze` lists them and deletes nothing |
| `Compress-System.ps1` | `72-compact` | Tiny: LZX compression, without the files that are read early in the start. Starts no new folder after 90 minutes. Program folders over 10 GB, or with a link to another folder, are left out |
| `Set-TinyStorage.ps1` | `20-tiny` | Paging file off, checked once after the restart. Recovery environment off, then its image deleted |
| `Block-WindowsUpdate.ps1` | `18-updates`, `21-light`, `22-standard` | Tiny: protected task files and the server block. Lite and Standard: removes that block |
| `Set-DevicePower.ps1` | `21-light`, `23-tuned`, `40-networking` | Power saving of PCI Express, USB, SATA and wired network adapters. Core parking, screen and sleep timeouts. Keeps every old value in `Backup\device-power.csv`. Standard puts them back, unless the user has chosen another value since. No change of core parking on Ryzen X3D with two chiplets |
| `Set-Timer.ps1` | `42-timer`, `22-standard` | Installs the 0.5 ms timer task. Standard removes it |
| `Set-Shell.ps1` | `15-performance`, `16-ui`, `70-final` | Taskbar pins, Start menu folders, shortcuts, settings for games in a window |
| `Remove-OneDrive.ps1` | `11-appx` | Uninstalls OneDrive, points Desktop, Documents and Pictures back to the user folder, deletes the OneDrive folders of every user |
| `Remove-Edge.ps1` | `17-edge` | Uninstalls Edge, keeps or repairs WebView2. Tiny: blocks a reinstall. Lite and Standard: deletes the empty Edge folder, because Windows updates fail when it stays |
| `Remove-DefenderFiles.ps1` | `13-defender` | Files of the Security app; on Tiny also the program and data folders |
| `Remove-StoreFiles.ps1` | `12-store-xbox` | Store and Xbox folders that no user has registered any more |
| `Repair-Search.ps1` | `31-search` | Puts back search parts that an older playbook removed |
| `Repair-Winget.ps1` | `70-final` | Registers App Installer again when it is missing. Tiny: removes its Store source |
| `Restore-AntiCheat.ps1` | `25-anticheat` | Only after an earlier install. See §7 |
| `Install-Browser.ps1` | `50-browser` | Skips if the browser exists. Tries winget (10 minute limit), then the installer in `Executables\Browsers` or the Firefox download, only if the file signature is valid. If both fail, the installer is put on the Desktop |
| `Copy-PostInstall.ps1` | `60-postinstall` | Copies the toolkit to the Desktop with robocopy, merging into an existing folder |
| `WALLPAPER-APPLY.ps1` | `19-wallpaper` | Replaces the system wallpapers and the lock screen picture, edits the default theme, sets the wallpaper for each user |
| `Write-Report.ps1` | `70-final` | Compares the task files with the state of Windows and writes the report |

## 5. Changes to the system

| Area | What changes | Where in the code |
|---|---|---|
| Services | Startup types and deletions ([SERVICES](reference/SERVICES.md)) | `10`, `12`, `13`, `17`, `18`, `20` to `23`, `30`, `70` |
| Registry | Policies and settings ([ACTIONS](reference/ACTIONS.md)) | All task files |
| Apps | Package removal, deprovisioning | `11`, `12`, `13`, `17`, `30` |
| Files | Removal of OneDrive, Edge, Defender, update and cleanup targets | `11`, `12`, `13`, `17`, `18`, `20`, `24`, `70` |
| Scheduled tasks | Telemetry tasks disabled, tasks of removed parts deleted. New under `\Atom\`: the timer task, and one-time startup tasks on Tiny | `12`, `13`, `17`, `18`, `20`, `24`, `42`, `70` |
| Boot settings | `bcdedit` values | `20`, `21`, `22`, `23`, `Restore-Defaults.ps1` |
| Network | TCP/IP, SMB, adapter settings, hosts file | `17`, `18`, `40`, `41` |
| Identity | Registered owner, manufacturer, drive label, wallpaper | `19`, `70` |

### 5.1 Shared task files

| File | Effect |
| --- | --- |
| `10-services` | Telemetry services off on every profile. Tiny and Lite: notification, diagnostic, sync and clipboard services off, silent elevation, reserved storage off. Tiny: sensors, Remote Desktop, phone, smart cards, backup, time sync and more off |
| `11-appx` | Removes packages by name pattern, clears Start menu caches, marks removed apps as deprovisioned, removes OneDrive |
| `14-privacy` | Lowest diagnostic data level, telemetry traces off, no advertising ID, suggestions, activity history, web search, Copilot, Recall or AI data collection. Location off as a normal setting (locked on Tiny). Tiny and Lite: no Spotlight or clipboard history. Tiny: no Windows Ink or Windows Hello. No automatic drive encryption |
| `15-performance` | Processor scheduling value 38 (favours the foreground program), fewer visual effects, no menu or startup delay, no mouse acceleration, fastest key repeat, default input queues. Background apps off on Tiny and Lite when search is unticked. Tiny: short hang and close timeouts, programs closed at shutdown (unsaved work can be lost). Lite and Standard: Windows default timeouts, Game Mode on, and on Windows 11 optimizations for windowed games and variable refresh rate |
| `16-ui` | Hides the taskbar search box (shows the search icon when search is kept), Task View, Copilot, Chat, widgets and news. Dark mode, classic context menu, extensions and hidden files shown, battery percentage shown. Tiny and Lite: pinned items, jump lists and recent files cleared, notifications off, Recycle Bin icon hidden, Start menu folders with old Windows tools removed |
| `40-networking` | ICMP redirects and the SMB1 server off. Tiny and Lite: multicast name resolution and administrative shares off, device power saving (§5.2). Connection attempts and congestion control: 2 and CTCP on Tiny, 4 and CUBIC on Lite and Standard |
| `41-gaming` | Deletes fixed socket buffers of earlier versions, so Windows uses its defaults |

### 5.2 Latency stack (`23-tuned`, Tiny and Lite)

| Group | Tweak and effect |
| --- | --- |
| Boot | Removes the forced platform clock |
| Timer | Global timer resolution requests allowed |
| Multimedia scheduler | 10% of CPU reserved for background work, network throttling off, games given high GPU, CPU and disk priority. Lazy mode off on Tiny |
| Service hosting | Services share host processes, which lowers the process count. The Xbox services keep their own on Lite |
| Memory | Kernel pageable, large system cache off, page combining on (Lite) |
| Power plan | Plugged in: minimum CPU 5%, maximum 100%, no core parking. Fast startup off |
| Device power (`Set-DevicePower.ps1`) | USB selective suspend, PCI Express and SATA link power saving off; interrupt moderation, energy saving and selective suspend off on wired adapters. Lite: only on desktops |
| Desktops | No standby and no screen timeout when plugged in |
| Graphics | Hardware GPU scheduling on. Driver timeouts stay as Windows sets them |
| Tiny only | Power throttling, energy estimation, Modern Standby and NVMe idle states off; virtualization-based security, Memory Integrity and Credential Guard off; VPN and data usage services off |
| Process count | Connected devices, file server, health and AI services off; telemetry launcher programs blocked. The compatibility check that decides on the next Windows version stays |
| Background apps | Denied by policy when search is unticked (Lite: also only when the Store and Xbox are removed) |
| Game Bar writer | Disabled when Game Bar is removed |

### 5.3 Profile layers and optional files

| File | Effect |
| --- | --- |
| `20-tiny` | Hypervisor and CPU mitigations off, SysMain off, hibernation, paging file and recovery environment off, System Restore, Delivery Optimization, Storage Sense off, fullscreen settings, maintenance tasks disabled |
| `21-light` | Blocks the old Help window, enables long file paths, System Restore off, hibernation off on desktops, Game Bar background recording off, deferred update policy, Delivery Optimization without other PCs, Defender scan CPU limit (Defender kept), small crash dumps |
| `22-standard` | Blocks the old Help window, Windows default elevation prompts, System Restore and crash dumps on, no update sharing with other PCs, Defender scan CPU limit (Defender kept) |
| `30-toggles` | Bluetooth, printing and search, as in [01 §5](01_PRODUCT.md#5-options-and-their-effects). With search unticked it also removes the Windows shell parts next to search: the shell kit (`UndockedDevKit`), the text service and pieces of `Client.CBS` |
| `31-search` | Runs when search is ticked, and always on Standard. Sets the services search relies on to their Windows start type. Writes `KeepSearch` = 1 for `17-edge`. Deletes the `SearchHost.exe` block of an earlier run, turns web results off, repairs what an older playbook removed, and clears the search cache last |
| `19-wallpaper` | Runs `WALLPAPER-APPLY.ps1` |
| `42-timer` | Copies `SetTimerResolution.exe` to `C:\Windows\Atom`, registers a SYSTEM logon task that requests 0.5 ms, starts it, and removes it if it uses more than 5% of one CPU core. Lite on Windows 10: removed, because a request there helps only the program that made it |
| `60-postinstall` | Copies the toolkit to the Desktop |
| `72-compact` | CompactOS (Tiny, Lite). Tiny then applies LZX compression. The status text gives 30 to 60 minutes |
| `70-final` | Cleanup, telemetry tasks disabled, telemetry opt-out variables, policy refresh, blocks the silent return of Outlook and Dev Home, owner information, drive label, winget, broken shortcuts, report, Explorer restart, temporary folders |

## 6. Removal logic and allowlists

| Target | How it is chosen | What is kept |
| --- | --- | --- |
| Apps | Name patterns in `11-appx`, `12`, `13`, `17`, `30`. Any installed package that matches is removed, for example Spotify, Disney, Teams and names containing `Copilot`; on Tiny and Lite also Terminal | App Installer (winget) |
| Store and Xbox | `12-store-xbox`: processes, services, packages, policies, tasks, and the folders of packages that no user has registered | Deployment and licence services stay manual for winget. Lite and Standard keep the account sign-in service |
| Defender | `13-defender`: services, driver entries, tasks, Security app, policies, files. Tiny also deletes the program and data folders | The driver files `WdFilter.sys` and `WdBoot.sys` stay on the disk. Without their entries they do not load. Lite and Standard keep Memory Integrity and the driver blocklist settings |
| Edge | `17-edge`: uninstall, packages, folders, policies, handlers. Tiny: also a placeholder file, a deny permission on the program folder and hosts entries | `System32\MicrosoftEdge*.exe`: they belong to the Windows web engine that draws the Windows 10 search window. The WebView2 runtime on every profile. Windows 11 with search kept installs it again when it is missing. Lite and Standard keep Edge Update for the security updates of WebView2; policies tell it not to install Edge. Microsoft applies those policies only on PCs in a company domain, so a feature update can bring Edge back |
| Windows Update (Tiny) | `18-updates`: policies, services deleted, task folders deleted, update programs blocked | Windows Installer, modules installer (DISM), cryptographic services; background transfer set to manual |
| Component store (Tiny) | `Trim-ComponentStore.ps1`: files in `WinSxS` with a single hard link, so nothing outside the store uses them. Deleting a file with more links frees nothing | Protected folders, the servicing parts, side-by-side assemblies that programs load from there, files in use. Skipped while servicing work is pending, then done once at the next start |
| Disk | `CLEANUP.ps1`, §4.1. Every path is checked first: empty paths, wildcards, drive roots and the main Windows folders are refused, and a link is removed without touching its target | The folder the playbook runs from |

On Tiny, features that Windows downloads through Windows Update (for example .NET Framework 3.5 and language packs) can no longer be installed online.

## 7. Safety gates and verification

| Gate | When | On failure |
|---|---|---|
| Supported build list | Before installation, by AME Wizard | The wizard does not continue (not verified) |
| Requirements: `Internet`, `DefenderToggled`, `NoAntivirus`, `NoPendingUpdates`, `PluggedIn` | Before installation | The wizard does not continue (not verified) |
| `tools\check-options.ps1` | Before a build | Build stops |
| Package integrity test (`7z t`) | After packing | Build stops |
| Value guard in `Restore-Defaults.ps1` and `Restore-AntiCheat.ps1` | Upgrades | A value is changed only if it still holds what the old playbook wrote. `Restore-AntiCheat.ps1 -WhatIf` lists changes only |
| Pending update check | Before every component store step | The step is skipped, or done at the next start (trim on Tiny) |
| Path check (`Resolve-AtomDeletePath`) | Before every folder deletion in a script | Nothing is deleted; the step is logged as failed |
| File signature check | Fallback browser installer | The installer is not run |
| Timer CPU guard | Tiny, Lite | Timer removed; `AbortedForCpu` recorded |
| Report | End of installation | Shows failed steps and differences. Nothing is rolled back |

Before the first change the start type of every service and driver is saved, and Standard makes a restore point. User files are not backed up.

### 7.1 Supported builds

9 builds are listed in `playbook.conf`. AME compares the build number exactly.

| Windows | Build |
| --- | --- |
| Windows 10 21H2, 22H2 | 19044, 19045 |
| Windows 11 21H2 | 22000 |
| Windows 11 22H2, 23H2 | 22621, 22631 |
| Windows 11 24H2 | 26100 |
| Windows 11 25H2 | 26200 |
| Windows 11 26H2 | 26300 |
| Windows 11 26H1 | 28000 |

## 8. Logging

| Log | Path | Never logged |
|---|---|---|
| Installation report | `C:\AtomOS-Report.txt` | User names and passwords |
| Step log | `C:\Windows\Atom\Logs\playbook.log` | User names: they are taken out of paths below `C:\Users` |
| Install state | `HKLM\SOFTWARE\Project Atom` (build, wizard choices, browser, timer, `TrimResult`, `StoreTrimmed`, `ReservedStorage`) | No personal data is written |
| AME Wizard log | Not verified | Not verified |

## 9. Protected resources

- App Installer (winget) is not removed.
- Tiny keeps Windows Installer, the modules installer and cryptographic services.
- Lite and Standard do not turn off virtualization-based security, Memory Integrity, the hypervisor or CPU mitigations.
- Standard writes no power or sleep settings.
- `Restore-Defaults.ps1` and `Restore-AntiCheat.ps1` do not change values that differ from what an older version wrote.
- The Secure Boot certificate task of Windows stays on. It is in the folder `\Microsoft\Windows\PI`.
- `ctldl.windowsupdate.com` is never blocked: Windows gets its root certificates from there.

## 10. External services and secrets

| Service | Used for | Setting name | Where it is stored |
|---|---|---|---|
| winget source | Browser installation | none | Not applicable |
| `download.mozilla.org` | Firefox fallback installer | none | URL in `Install-Browser.ps1` |
| 2 blocked host names of Edge | Tiny only: `17-edge` points them to `0.0.0.0`. Lite and Standard remove the block | none | Hosts file, block `Edge servers` |
| 37 blocked host names of Windows Update and the Store | Tiny only: `Block-WindowsUpdate.ps1`. Lite and Standard remove the block | none | Hosts file |
| `go.microsoft.com` | WebView2 installer, Windows 11 with search kept, only when the runtime is missing | none | Link in `Remove-Edge.ps1` |
| Package password | Opening the `.apbx` (public AME convention) | 7-Zip password argument | `tools\build_apbx.ps1` |

Lines of the user in the hosts file are never changed. The playbook uses no API key or account.
