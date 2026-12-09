# Atom Playbook: product

Applies to version `0.1.1`.

This page describes the current source, which is version `0.1.1` ([VERIFICATION](releases/0.1.1/VERIFICATION.md)). Effects are read from the code. Only the checks named in the release records were run on a live system.

## 1. Problem and concept

Windows ships with apps, background services and settings that a gaming or low-resource PC does not need. They use disk space, processes and RAM.

AtomOS is an [AME Wizard](https://ameliorated.io) playbook that removes them and applies latency settings. You pick one of three profiles and a few options. The playbook name is `AtomOS`. The wizard title is `Atom Playbook`.

## 2. Deliverables and output locations

| Deliverable | Location |
|---|---|
| Playbook package | `AtomPlayBookv0.1.1.apbx` in the repository root. Not stored in git |
| Toolkit on the target PC | `Desktop\PostInstall` |
| Installation report | `C:\AtomOS-Report.txt` |
| Timer program (Tiny, Lite) | `C:\Windows\Atom\SetTimerResolution.exe` |
| Logon task (Tiny, Lite) | `\Atom\Atom-TimerResolution` |
| Playbook state | `HKLM\SOFTWARE\Project Atom` |

## 3. Locked rules

Rules that must stay true. Changing one needs the owner's approval.

| ID | Rule | Enforced by |
|---|---|---|
| L1 | Nothing during installation opens a popup or waits for a click | `tools\check-options.ps1` (Edge uninstall switches), `Executables\Install-Browser.ps1` |
| L2 | Anti-cheat games stay supported on Lite and Standard with Keep Defender. Virtualization-based security and Memory Integrity are turned off only on Tiny | Profile conditions in `13-defender.yml` and `23-tuned.yml`; `Restore-AntiCheat.ps1` |
| L3 | `0.1.1` applies over any earlier AtomOS version (`0.0.9`, `0.1.0`). Beyond the chosen profile's own actions and the anti-cheat settings, it restores nothing | `playbook.conf` (`UpgradableFrom`), `Restore-AntiCheat.ps1` |
| L4 | Every wizard option works | `tools\check-options.ps1` (option names, page limits, task references). Behaviour needs a test install |
| L5 | App Installer (winget) is not removed | No removal pattern matches it; `70-final.yml` registers it again if missing |
| L6 | EXE and MSI installers keep working on Tiny | `18-updates.yml` leaves Windows Installer, the modules installer and cryptographic services |
| L7 | Tiny always removes Defender, the Store and Xbox | `Configuration\main.yml` |
| L8 | Edge is removed on every profile, even when the browser choice is None | `Configuration\main.yml` |
| L9 | These are intended: OneDrive removal including each user's folder, the cleanup deletions, restore point removal, the component trim on Tiny, and the limited scope of Standard | `Executables\CLEANUP.ps1`, `24-shrink.yml`, `main.yml` |
| L10 | The playbook does not install AtomToolBox | `60-postinstall.yml` |
| L11 | When Windows Search is kept, every service and Windows part Start search needs is kept or turned on | `Configuration\Tasks\31-search.yml`, `30-toggles.yml` |

L1 to L3, L9 and L11 record owner statements of 2026-12-01 and 2026-12-02.

## 4. Profiles, modes and tiers

| Name | For | Difference |
|---|---|---|
| Tiny | A dedicated gaming or minimal PC where Windows features and recovery do not matter. Not for Valorant, FACEIT, WSL, Docker or Hyper-V | Maximum removal. No Defender, Store, Windows Update, paging file or recovery environment |
| Lite (default, recommended in the wizard) | A daily gaming PC that should still update | Latency settings. Windows Update deferred. Recovery environment kept |
| Standard | Removals and privacy settings without latency or power changes | Shared changes only. Services, elevation prompts and Windows Update restored |

Every row of the difference between profiles: [PROFILE_COMPARISON](reference/PROFILE_COMPARISON.md).

### 4.1 What every profile does

- Disables telemetry, diagnostics, sync and many rarely used services, including Remote Desktop, mobile hotspot and connection sharing, smart cards and phone services. Lite and Standard bring some back.
- Removes preinstalled apps, including Photos, Calculator, Snipping Tool, Camera, Paint, Terminal, media codecs, widgets, Teams, Outlook, Copilot and Recall packages.
- Removes OneDrive and Microsoft Edge.
- Applies privacy settings: no advertising ID, suggestions, location, activity history, clipboard history, web search in Start, biometrics or AI data collection.
- Applies performance basics: fewer visual effects, no mouse acceleration, fastest key repeat.
- Cleans the taskbar and Start menu, shows file extensions and hidden files, switches to dark mode, turns notification pop-ups off, restores the classic Windows 11 right-click menu.
- Tunes TCP/IP, SMB and network adapter power features.
- Replaces the wallpaper and lock screen picture.
- Disables reserved storage and runs a disk cleanup.
- Copies the post-install toolkit to the Desktop.

### 4.2 Tiny

| Area | Change |
| --- | --- |
| Removed | Defender (with drivers and program folders), Microsoft Store, Xbox, Game Bar, WordPad, IE mode, PowerShell ISE |
| Windows Update | Removed permanently: services and tasks deleted, update programs blocked, settings page hidden, no update servers or driver downloads. Windows Installer, DISM and background transfer stay. Delivery Optimization off |
| Security | Virtualization-based security, Memory Integrity, driver blocklist, early-launch anti-malware, SEHOP, XFG and Spectre/Meltdown mitigations off |
| Hypervisor | Off |
| Memory and disk | SysMain off (so no memory compression or page combining), no paging file, no crash dumps, no hibernation, CompactOS plus LZX compression, component store trimmed, Storage Sense and automatic maintenance off |
| Recovery | Recovery environment disabled and deleted, System Restore off |
| Input and display | Smaller mouse and keyboard queues, keyboard thread priority raised, legacy exclusive fullscreen preferred |
| Latency stack | All of it (§4.5) |

### 4.3 Lite

| Area | Change |
| --- | --- |
| Latency stack | All of it (§4.5) |
| Windows Update | Notifies before downloading, no forced restart, feature updates deferred 365 days, quality updates 7 days, no driver updates |
| Restored services | Time sync, drive optimisation, Windows biometric service, update repair service, brightness service. On demand: connection sharing (WSL2 and Hyper-V networking) and the WSL file service |
| Programs and input | Windows default shutdown timeouts and mouse and keyboard queues, long file paths enabled, no Modern Standby override |
| Recovery | Recovery environment kept. System Restore, Volume Shadow Copy and hibernation off |
| Diagnostics | Automatic memory dumps, no automatic restart after a blue screen, boot failures shown |
| Security | Silent elevation prompts. Virtualization-based security and Memory Integrity left to Windows |
| Compression | CompactOS |
| Game Bar | Background recording off when the Store and Xbox are kept |

A virtual machine run on 2026-12-01 showed the Lite service states above. The long file paths, Windows default timeouts and queues, Modern Standby change and Game Mode change were **not tested**.

### 4.4 Standard

| Area | Change |
| --- | --- |
| Restored services | Volume Shadow Copy, time sync, drive optimisation, biometrics, diagnostic policy, SysMain, themes, font cache and others (see [SERVICES](reference/SERVICES.md)) |
| Elevation prompts | Windows default prompt on the secure desktop |
| Recovery | Recovery environment kept. System Restore switched on, but existing points are deleted and the cleanup sets restore point disk space to zero |
| Windows Update | Policies cleared, services restored, the update download and signature folders renamed so Windows rebuilds them |

Standard does not run the latency stack, the timer program or compression.

### 4.5 The latency stack (Tiny and Lite)

| Group | What it does |
| --- | --- |
| Timer | A 0.5 ms system timer program starts at logon. Windows is told to honour timer requests globally |
| Scheduler | Multimedia scheduler favours games, network throttling off, services grouped into fewer processes |
| Memory | Kernel stays pageable, large file cache off, identical memory pages combined (Lite) |
| Power | CPU cores stay unparked; PCIe, USB, SATA and NVMe power saving off; power throttling off; Modern Standby off on Tiny. On PCs without a battery the screen and system never sleep |
| Graphics | GPU timeout 10 seconds with recovery on, hardware accelerated GPU scheduling on |
| Process priority | Higher priority for the font host, text input and shell infrastructure processes |
| Network | Interrupt moderation off |
| Fewer processes | Phone and nearby share, built-in VPN, folder sharing from this PC, data usage, notification and telemetry processes off |

### 4.6 Upgrading from 0.0.9

`0.1.1` can be applied on top of `0.0.9` or `0.1.0` (`UpgradableFrom` = `any`). All actions of the chosen profile run again, including those that set services back, for example on Standard. No step reinstalls removed apps or features.

One step exists only for upgrades: on Lite or Standard with **Keep Defender**, settings that block anti-cheat software are removed. A PC that ran Tiny should be reinstalled before you use it for anti-cheat games.

## 5. Options and their effects

| Option | Values | Default | Exact effect | Can be undone |
|---|---|---|---|---|
| Profile (page 1) | Tiny, Lite, Standard | Lite | §4 | No. A Windows reinstall is the only complete way back |
| Browser (page 2) | None, Brave, Firefox, Chrome | Brave | Silent install with winget, then the vendor installer if winget fails. Edge is removed in every case | Yes, uninstall the browser |
| Bluetooth (page 3) | Ticked, unticked | Unticked | Unticked on Tiny and Lite: Bluetooth services and drivers, radio switch and pairing flow disabled | Partly. `bluetooth.bat` restores two services |
| Printing (page 3) | Ticked, unticked | Unticked | Unticked on Tiny and Lite: spooler, scan, print and printer setup services disabled. Print to PDF stops too | Partly. `printer.bat` restores the spooler |
| Windows Search (page 3) | Ticked, unticked | Unticked | Unticked on Tiny and Lite: search service disabled, search app packages removed, Windows 11 search host blocked, Store apps stopped from running in the background. Ticked, and always on Standard: the search service and the services Start search relies on (user and contact data, connected devices, push notifications, account sign-in) are turned on, the Windows shell parts next to search stay, web results are off, the search cache is cleared, search blocks from an earlier run are removed, the Search app packages are registered again if an earlier run removed them, background apps are allowed again, and the taskbar shows the search icon | Partly. Removed packages are not restored |
| Store and Xbox (page 4) | Keep, Remove | Keep | See below. Tiny always removes them | Partly. `search-store.bat` restores services. Removed packages are not verified as restorable |
| Defender (page 5) | Keep, Remove | Keep | Remove deletes Defender services, driver service entries, tasks, SmartScreen and the Security app. Tiny always removes Defender | No. Needs a repair install |

| Choice | Detail |
| --- | --- |
| Page 3 on Standard | Bluetooth, printing and search are kept whatever you choose |
| Device setup service (`DsmSvc`) | Disabled only when both Bluetooth and Printing are unticked |
| Keep Store and Xbox | Store, Xbox apps and Game Bar stay. Lite turns off background recording |
| Remove Store and Xbox | Removes the Store, Xbox apps, Game Bar and game capture, and disables the Xbox services. Game Mode is turned off on Tiny and Standard; Lite leaves it on. On Tiny and Lite with Search unticked, Microsoft account sign-in inside apps stops working (affects Game Pass and Minecraft). Standard switches the sign-in and Store install services back to manual at the end |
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

| State | Meaning |
|---|---|
| `RUNNING` | Not applicable: the playbook defines no step states. It sends progress text only |
| `OK` | Not applicable: see above |
| `SKIP` | Not applicable: an action that fails or does not exist on your build is ignored without a message |
| `FAIL` | Not applicable: actions use `errorAction: Ignore` |
| `TIMEOUT` | Not applicable: no action defines a time limit |

## 7. Reports, state and undo

| What | Where | How to undo |
|---|---|---|
| Installation report | `C:\AtomOS-Report.txt` | Delete the file |
| State keys | `HKLM\SOFTWARE\Project Atom` | Not needed |
| Changes to Windows | Registry, services, tasks, files | No full uninstall. Revert scripts below, or reinstall Windows |

### 7.1 Report lines

| Line | Meaning |
| --- | --- |
| `Generated`, `Windows` | Time, Windows edition and build |
| `C: free`, `C: used` | Disk space after installation |
| `Reserved storage` | Whether reserved storage is disabled |
| `Pagefile`, `hiberfil.sys` | Whether the paging and hibernation files exist |
| `WinRE` | Recovery environment state |
| `CompactOS` | Whether system files are compressed |
| `Memory compression` | Windows memory compression state |
| `Windows Update`, `SysMain start type` | Whether the update service exists, and the SysMain startup type |
| `Edge`, `OneDrive setup`, `Copilot packages` | Whether the removals landed |
| `App Installer`, `winget` | Whether the package manager is available |
| `Atom tasks` | Number of scheduled tasks under `\Atom\` |
| `NIC`, `NIC RSC` | Network adapter driver and offload state |
| `CPU top`, `Size ...` | Busiest processes and large system folders |

`PRESENT`, `still enabled` or `not set` can be expected on some profiles. For example Lite and Standard keep the paging file. The report matches English command output, so some lines show "unknown" on other display languages.

### 7.2 Revert scripts

| Script in `PostInstall\3 Reverts` | Restores |
| --- | --- |
| `restore-lean-services.bat` | Phone and nearby share, VPN, folder sharing, data usage, notification services, background apps, search host block, telemetry launcher blocks, System Restore and hibernation |
| `uncompact.bat` | Turns CompactOS off |
| `timer.bat` | Removes the timer task and its startup entry |
| `bluetooth.bat` | Bluetooth support and audio gateway services |
| `printer.bat` | Print spooler |
| `winsearch.bat`, `search-store.bat` | Search service; Store related services |
| `sysmain.bat`, `qwave.bat` | SysMain; quality audio video service |
| `Telemetry.bat`, `Geolocation.bat`, `Phone.bat` | Telemetry, location and phone services |
| `clipboard.bat` | Clipboard history |
| `HyperV.bat` | Hyper-V guest services |
| `Fix Network Icon (Enable Network Services).bat`, `Fix WiFi.bat` | Network and Wi-Fi services |
| `Enable NVIDIA Control Panel.bat`, `Enable Webcam.bat` | NVIDIA container; webcam drivers |

The paging file script is in `PostInstall\0 Start`. No script restores removed apps, Defender, Edge, deleted files or the trimmed component store.

## 8. Access and licensing

The source is under the MIT licence ([LICENSE](../LICENSE)). The playbook has no account, key or licence check.

The `.apbx` is a zip archive with the standard AME playbook password, a public convention set in `tools\build_apbx.ps1`. With it you can open the package and read every file before you run it.

The project is not affiliated with Microsoft or Ameliorated LLC. Windows is a trademark of Microsoft Corporation. Credits: AME Wizard, 7-Zip and AtomToolBox.
