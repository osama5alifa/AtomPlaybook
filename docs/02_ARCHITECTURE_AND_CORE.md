# Atom Playbook: architecture and core

Applies to version `0.1.1`.

This page describes the current source, which is version `0.1.1` ([VERIFICATION](releases/0.1.1/VERIFICATION.md)). Behaviour is read from the code. Only the checks named in the release records were run on a live system.

## 1. Module layout

| Module | Path | Job | Depends on |
|---|---|---|---|
| Manifest | `playbook.conf` | Name, version, supported builds, requirements, wizard pages | `Images\` |
| Entry file | `Configuration\main.yml` | Records state, stops processes, runs the task files and applies profile conditions | `playbook.conf` option names |
| Task files (25) | `Configuration\Tasks\*.yml` | Services, registry values, app removal, scheduled tasks, commands | `Executables\`, `PostInstall\` |
| Scripts | `Executables\` | Cleanup, wallpaper, browser install, anti-cheat restore, toolkit copy | Windows PowerShell |
| Toolkit | `PostInstall\` | Manual tools copied to the Desktop. Source of the timer program and fallback browser installers | none |
| Images | `Images\` | Browser icons, wallpaper, playbook picture | none |
| Checks and build | `tools\` | Static check, packaging, measurement | 7-Zip (build) |

AME Wizard runs the actions with TrustedInstaller rights unless an action says otherwise. `60-postinstall.yml` asks for `Admin`. Some actions run as the signed-in user with elevation (`runas: currentUserElevated`).

Two scripts in `Executables\` are packaged but run by no action: `APPX-REMOVER.ps1` and `WALLPAPER.bat`.

## 2. Startup sequence

1. AME Wizard reads `playbook.conf`, checks the supported build and the requirements, and shows the five pages.
2. `main.yml` writes `PreviousInstall`, `DetectedBuild`, `DetectedVersion` and `DetectedCaption` under `HKLM\SOFTWARE\Project Atom`.
3. `main.yml` stops Explorer, search, shell, widget, Edge and OneDrive processes to release locks.
4. The task files run in the order below.
5. `70-final.yml` writes the report and restarts Explorer. The PC restarts when the playbook finishes.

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

`72-compact` runs before `70-final` because the final stage deletes `%TEMP%`, where AME extracts the task files.

## 3. Data, configs and assets

| Item | Path | Format | Validated by |
|---|---|---|---|
| Manifest | `playbook.conf` | XML | `tools\check-options.ps1`: XML, page limits, defaults, images |
| Actions | `Configuration\*.yml` | YAML with AME tags | Same check: option names, task paths, script names, one-line syntax |
| Scripts | `Executables\`, `PostInstall\`, `tools\` | `.ps1`, `.bat`, `.cmd`, `.reg` | Same check: PowerShell parse, line endings, `.reg` headers |
| Wizard images | `Images\*.png` | PNG | Same check: file exists |
| Wallpaper source | `Images\img0.png` | PNG | Not checked |
| App snapshot (run time) | `%SystemRoot%\Temp\atom-appx-before.txt` | Text | Not checked |

## 4. Execution pipeline

Counts cover `main.yml` and the task files on 2026-12-01.

| Step type | What it does | Severity | Timeout | Cleanup |
|---|---|---|---|---|
| `!registryValue` (460) | Writes or deletes a registry value | Errors ignored | None | None |
| `!service` (240) | Changes startup type or deletes a service | Errors ignored | None | None |
| `!appx` (183) | Removes packages or clears their cache | Errors ignored | None | None |
| `!registryKey` (74) | Adds or deletes a key | Errors ignored | None | None |
| `!run` (45) | Starts a program or script | Errors ignored | None in the playbook | None |
| `!powerShell` (43) | Runs inline PowerShell | Errors ignored | None in the playbook | None |
| `!taskKill` (39) | Stops processes | Errors ignored | None | None |
| `!scheduledTask` (23) | Deletes a task or task folder | Errors ignored | None | None |
| `!cmd` (15) | Runs a command line | Errors ignored | None. `weight` only sets progress size | None |
| `!status` | Shows progress text | Not applicable | None | None |
| `!task` | Runs another task file | Not applicable | None | None |

Every one-line action sets `errorAction: Ignore`. If something does not exist on your build, it is skipped. A failure is not shown.

### 4.1 `CLEANUP.ps1`

All profiles run it. Tiny runs it a second time with `-FullWinSxS -Extreme`. Errors are silenced.

1. Uninstalls OneDrive and deletes its program data, registry entries, tasks and **every user's `OneDrive` folder**.
2. Uninstalls Edge with the force switch and deletes its folders.
3. Runs Disk Cleanup (waits up to 10 minutes), then deletes `Windows.old`, `$WinREAgent`, setup logs, kernel reports, the update download folder, the package cache and error reports. Deletes shadow copies.
4. Removes Calculator.
5. With `-Extreme` only: removes the recovery environment, paging files, hibernation and reserved storage.
6. Runs a second Disk Cleanup preset.
7. Clears the first 100 event log channels and turns off three diagnostic logs.
8. Deletes restore points and sets their disk space to zero.
9. Deletes the first 500 items in each of 11 folders under `%SystemRoot%`, and the first 1000 items in `%TEMP%`.
10. Removes optional capabilities: math recognizer, text recognition, speech, handwriting, face sign-in, wallpapers, Quick Assist, Steps Recorder, Media Player.
11. Cleans the component store. With `-FullWinSxS` also resets it.
12. Turns off last-access time stamps and short file names.

| Known fault | Effect |
| --- | --- |
| The script calls `WaitFor()` on processes. That method does not exist (checked on Windows PowerShell 5.1) | It does not wait for, or stop, the OneDrive and Edge uninstallers, the second Disk Cleanup, `vssadmin`, or `DISM`. Two `DISM` runs can overlap on Tiny. Effect on a real installation not tested |
| `$Windows.~BT`, `$Windows.~WS` and `$PatchCache$` are inside double quotes | PowerShell expands them as empty variables, so these three folders are not deleted by those lines |

### 4.2 Other scripts

| Script | Run by | What it does |
| --- | --- | --- |
| `WALLPAPER-APPLY.ps1` | `19-wallpaper` | Converts the AtomOS picture, replaces system wallpapers and the lock screen picture, edits the default theme, applies the wallpaper for each user, turns off Spotlight, removes Start menu folders and pinned items, deletes a list of shortcuts (inbox apps and Office) |
| `Install-Browser.ps1` | `50-browser` | Skips if the browser exists. Tries winget (10 minute limit). Then the bundled Brave or Chrome installer, or the Firefox download, only if the file signature is valid. Silent. Stores `Browser` and `BrowserInstall` under `HKLM\SOFTWARE\Project Atom` |
| `Restore-AntiCheat.ps1` | `25-anticheat` | Only after an earlier install. See §7 |
| `Copy-PostInstall.ps1` | `60-postinstall` | Copies the toolkit to the Desktop with robocopy, merging into an existing folder |

## 5. Changes to the system

| Area | What changes | Where in the code |
|---|---|---|
| Services | Startup types and deletions ([SERVICES](reference/SERVICES.md)) | `10`, `12`, `13`, `17`, `18`, `20` to `23`, `30`, `70` |
| Registry | Policies and settings ([ACTIONS](reference/ACTIONS.md)) | All task files |
| Apps | Package removal, deprovisioning | `11`, `12`, `13`, `17`, `30` |
| Files | Removal of OneDrive, Edge, Defender, update and cleanup targets | `13`, `17`, `18`, `20`, `24`, `CLEANUP.ps1` |
| Scheduled tasks | Deletions and disables. One new logon task for the timer | `12`, `13`, `17`, `18`, `20`, `42`, `70` |
| Boot settings | `bcdedit` values | `13`, `20`, `21`, `22`, `23`, `CLEANUP.ps1` |
| Network | TCP/IP, SMB, adapter settings, hosts file | `17`, `23`, `40`, `41` |
| Identity | Registered owner, manufacturer, drive label, wallpaper | `19`, `70` |

### 5.1 Shared task files

| File | Effect |
| --- | --- |
| `10-services` | Turns off telemetry, diagnostics, cloud sync, system, network, phone, smart card and backup services. Notification services on Tiny and Lite. Silent elevation (Standard restores the default). Disables reserved storage |
| `11-appx` | Saves the list of installed packages, removes packages by name pattern, clears Start menu and search caches, marks removed apps as deprovisioned, stops OneDrive, disables file sync, deletes the OneDrive installer |
| `14-privacy` | Lowest diagnostic data level, no advertising ID, suggestions, Spotlight content or silent app installs. Location off. App permission policies set to 0, which leaves permissions to the user. No activity or clipboard history, Ink data collection, Cortana, web search, Wi-Fi Sense, biometrics, Windows Backup, Copilot or AI data collection. Removes Steps Recorder and Windows Media Player |
| `15-performance` | Processor scheduling value 38 (favours the foreground program), background apps off, fewer visual effects, no menu or startup delay, no mouse acceleration, fastest key repeat, GPU throttling off, an NVIDIA HDCP value (protected video playback can be affected). Tiny and Standard: short hang and close timeouts, programs closed at shutdown (unsaved work can be lost) and shorter input queues |
| `16-ui` | Hides the taskbar search box (shows the search icon when search is kept), Task View, Copilot, Chat, widgets and news. Large combined taskbar buttons. Clears pinned items, jump lists and recent files. Explorer changes, notification pop-ups off, dark mode without transparency, classic context menu, Recycle Bin icon hidden, extensions and hidden files shown, some Start menu folders removed, battery percentage shown, PowerShell shortcut kept |
| `40-networking` | TCP/IP window and connection values, NetBIOS point-to-point mode, multicast name resolution off, SMB values, `DisableSMB1`, administrative shares off, `netsh` global settings and CTCP. Adapter: interrupt moderation, energy saving, wake-on-LAN, flow control and offload coalescing off; receive side scaling on. Tiny and Standard: shutdown timeouts |
| `41-gaming` | Socket receive and send buffers 16 KB, fast-path thresholds 1 KB |

The file `40-networking` writes the value `DisableSMB1`. Whether Windows reads that name is not verified.

### 5.2 Latency stack (`23-tuned`, Tiny and Lite)

| Group | Tweak and effect |
| --- | --- |
| Boot | Removes the forced platform clock; data execution prevention set to opt-in |
| Timer | Global timer resolution requests allowed |
| Multimedia scheduler | 10% of CPU reserved for background work, network throttling and lazy mode off, games given high GPU, CPU and disk priority |
| Service hosting | Services share host processes, which lowers the process count |
| Memory | Kernel pageable, large system cache off, page combining on (Lite) |
| Power | Minimum CPU 5%, maximum 100%, core parking, PCIe link power saving, power throttling, energy estimation, fast startup and away mode off. Modern Standby override on Tiny only |
| Device power | USB selective suspend, PCIe, SATA and NVMe power saving off |
| Desktops | No standby, screen timeout or lid action when no battery is present |
| Graphics | Driver timeout 10 s with recovery, hardware GPU scheduling on |
| Priority | High priority for font host, text input and shell processes |
| Network | Interrupt moderation off |
| Tiny only | Virtualization-based security, Memory Integrity and Credential Guard off |
| Process count | Connected devices, VPN, file server, data usage, inventory, health and AI services off; telemetry launcher programs blocked |
| Background apps | Denied by policy when Search is unticked |
| Game Bar writer | Disabled when Game Bar is removed |

### 5.3 Profile layers and optional files

| File | Effect |
| --- | --- |
| `20-tiny` | Hypervisor and CPU mitigations off, SysMain off, hibernation, paging file and crash dumps off, recovery environment and System Restore off, WordPad, IE mode and PowerShell ISE removed, component cleanup, Delivery Optimization, Storage Sense and automatic maintenance off, input and fullscreen settings, maintenance tasks deleted |
| `21-light` | Blocks the old Help window, restores a few services, enables long file paths, keeps restore points and shadow copies off, turns hibernation off, Game Bar background recording off, deferred update policy, crash settings |
| `22-standard` | Blocks the old Help window, restores service startup types, elevation prompts, System Restore and crash settings. Writes no power settings |
| `30-toggles` | Bluetooth, printing and search, as in [01 §5](01_PRODUCT.md#5-options-and-their-effects). With Search unticked it also removes the Windows shell parts next to search: the shell kit (`UndockedDevKit`), the text service and pieces of `Client.CBS` |
| `31-search` | Runs when Search is ticked, and always on Standard. Sets `WSearch` to Automatic and the services Start search relies on to their Windows startup type: `UserDataSvc`, `UnistoreSvc`, `PimIndexMaintenanceSvc` (Manual), `CDPSvc`, `CDPUserSvc`, `WpnService`, `WpnUserService` (Automatic), `TokenBroker` (Manual). Writes `HKLM\SOFTWARE\Project Atom` : `KeepSearch` = 1 for `17-edge`. Deletes the `SearchHost.exe` block left by an earlier run. Turns the background apps setting back on. Turns web results off. After an older playbook: restores missing web engine helpers on Windows 10 with `sfc /scanfile` and registers the shell packages again. Clears the search cache last. Not tested on a live system |
| `19-wallpaper` | Runs `WALLPAPER-APPLY.ps1` and turns off Spotlight |
| `42-timer` | Copies `SetTimerResolution.exe` to `C:\Windows\Atom`, registers a SYSTEM logon task that requests 0.5 ms (a `Run` entry if the task cannot be registered), starts it, and removes it if it uses more than 5% of total CPU. How far one program's request affects others depends on the Windows version; not verified |
| `60-postinstall` | Copies the toolkit to the Desktop |
| `72-compact` | CompactOS (Tiny, Lite). Tiny then applies LZX compression to Windows, Program Files and ProgramData. The status text gives 30 to 60 minutes |
| `70-final` | Component store reset (Tiny, Lite), `CLEANUP.ps1`, Windows Update repair (Standard), temporary files and logs deleted, telemetry and maintenance tasks disabled (update tasks on Tiny), telemetry opt-out variables, policy refresh, blocks automatic reinstall of Outlook, Copilot and Dev Home (Tiny, Lite), owner information, drive label, winget re-registration, broken shortcut removal, report, Explorer restart |

## 6. Removal logic and allowlists

| Target | How it is chosen | What is kept |
| --- | --- | --- |
| Apps | Wildcard name patterns in `11-appx`, `12`, `13`, `17`, `30`. Any installed package that matches is removed, for example Spotify, Disney, Teams, Terminal, and names containing `Widget` or `Copilot` | App Installer (winget) |
| Names containing `AI.` | `30-toggles`, Tiny and Lite with Search unticked. This includes OpenAI apps | Not applicable |
| Store and Xbox | `12-store-xbox`: processes, services, packages, files, policies, tasks | Deployment and licence services stay manual for winget |
| Defender | `13-defender`: services, driver service entries, tasks, menus, Security app, policies, files. Tiny also deletes driver files and folders | Lite and Standard keep Memory Integrity and the driver blocklist settings |
| Edge | `17-edge`: uninstall, packages, files, tasks, policies, handlers, placeholder file, deny permissions on folders, hosts entries | `System32\MicrosoftEdge*.exe` stay: they belong to the Windows web engine that draws the Windows 10 search window. On Windows 11 with `KeepSearch` = 1, the WebView2 runtime in `Program Files (x86)\Microsoft\EdgeWebView` stays: it draws the search window. Its files are hardlinks, so deleting `EdgeCore` leaves them. If the runtime or its `pv` registration is gone, `17-edge` downloads Microsoft's standalone runtime (fwlink 2124701, ARM64 2099616), installs it silently, then deletes the updater services, tasks and folders it brings, and leaves `EdgeCore` without the deny rule. Result in `HKLM\SOFTWARE\Project Atom` : `WebView2` (`kept`, `reinstalled`, `install failed`, `download failed`). WebView2 gets no updates |
| Windows Update (Tiny) | `18-updates`: policies, services deleted, task folders deleted, update programs blocked | Windows Installer, modules installer (DISM), cryptographic services; background transfer set to manual |
| Component store (Tiny) | `24-shrink` compares the saved package list with the installed list and deletes matching folders in `WindowsApps`, `AppRepository` and `WinSxS`, plus `WinSxS\Backup` and `WinSxS\Temp` | Folders of apps still installed are not selected. The name pattern can match related components |
| Disk | `CLEANUP.ps1`, §4.1 | Not applicable: there is no allowlist |

On Tiny, features that Windows downloads through Windows Update (for example .NET Framework 3.5 and language packs) can no longer be installed online.

## 7. Safety gates and verification

| Gate | When | On failure |
|---|---|---|
| Supported build list | Before installation, by AME Wizard | The wizard does not continue (not verified) |
| Requirements: `Internet`, `DefenderToggled`, `NoAntivirus`, `PluggedIn` | Before installation | The wizard does not continue (not verified) |
| `tools\check-options.ps1` | Before a build | Build stops |
| Package integrity test (`7z t`) | After packing | Build stops |
| Value guard in `Restore-AntiCheat.ps1` | Upgrades | A value is removed only if it still holds what the old playbook wrote. `-WhatIf` lists changes only |
| File signature check | Fallback browser installer | The installer is not run |
| Timer CPU guard | Tiny, Lite | Timer removed; `AbortedForCpu` recorded |
| Report | End of installation | Shows what did not land. Nothing is rolled back |

There is no backup or restore point before changes.

### 7.1 Supported builds

20 builds are listed in `playbook.conf`.

| Family | Builds |
| --- | --- |
| Windows 10 21H2, 22H2 | 19044, 19045 |
| Windows 11 21H2 | 22000 |
| Windows 11 22H2, 23H2 | 22621, 22631, 23620 |
| Windows 11 24H2 | 26100 |
| Windows 11 25H2 | 26200 |
| Windows 11 26H2 | 26300 |
| Windows 11 26H1 and insider range | 27000, 27100, 27200, 27300, 27400, 27500, 27600, 27700, 27800, 27900, 28000 |

## 8. Logging

| Log | Path | Never logged |
|---|---|---|
| Installation report | `C:\AtomOS-Report.txt` | The script writes no user names or passwords |
| Install state | `HKLM\SOFTWARE\Project Atom` (build, browser, timer, `ShrinkGB`, `AntiCheatRestored`) | No personal data is written |
| AME Wizard log | Not verified | Not verified |

## 9. Protected resources

- App Installer (winget) is not removed.
- Tiny keeps Windows Installer, the modules installer and cryptographic services.
- Lite and Standard do not turn off virtualization-based security, Memory Integrity, the hypervisor or CPU mitigations.
- Standard writes no power or sleep settings.
- `Restore-AntiCheat.ps1` does not change values that differ from what an older version wrote.

## 10. External services and secrets

| Service | Used for | Setting name | Where it is stored |
|---|---|---|---|
| winget source | Browser installation | none | Not applicable |
| `download.mozilla.org` | Firefox fallback installer | none | URL in `Install-Browser.ps1` |
| 11 blocked host names (Edge, delivery, telemetry) | `17-edge` points them to `0.0.0.0` | none | Target PC hosts file |
| Package password | Opening the `.apbx` (public AME convention) | 7-Zip password argument | `tools\build_apbx.ps1` |

The blocked hosts include `dl.delivery.mp.microsoft.com` and `settings-win.data.microsoft.com`. This can affect Store or update downloads. The playbook uses no API key or account.
