# AtomOS Playbook documentation (version 0.1.0)

AtomOS is an [AME Wizard](https://ameliorated.io) playbook for Windows 10 and 11. It removes preinstalled software, turns off background services and applies performance and latency settings. You choose one of three profiles (**Tiny**, **Lite**, **Standard**) and a few options.

> **Read [Important warnings](#important-warnings) first.** The playbook permanently deletes data and Windows components, including each user's local `OneDrive` folder.

## Contents

1. [How it works](#how-it-works)
2. [Requirements and supported builds](#requirements-and-supported-builds)
3. [Installing, upgrading and checking](#installing-upgrading-and-checking)
4. [Important warnings](#important-warnings)
5. [Wizard options](#wizard-options)
6. [The profiles in detail](#the-profiles-in-detail)
7. [Full profile comparison](#full-profile-comparison)
8. [All tweaks explained](#all-tweaks-explained)
9. [Scripts that run during installation](#scripts-that-run-during-installation)
10. [Post-install toolkit](#post-install-toolkit)
11. [Undoing changes](#undoing-changes)
12. [Build and check tools](#build-and-check-tools)
13. [Appendix A: every service](#appendix-a-every-service)
14. [Appendix B: every action](#appendix-b-every-action)

## How it works

A playbook is an `.apbx` file: a zip archive with the password `malte` (the AME convention). You can open it and read every file before running it.

| Part | Purpose |
| --- | --- |
| `playbook.conf` | Name, version, supported builds, requirements and the wizard pages |
| `Configuration\main.yml` | Runs the task files in order and decides which ones each choice enables |
| `Configuration\Tasks\*.yml` | The actions: services, registry values, app removal, commands |
| `Executables\` | PowerShell scripts used by the actions |
| `PostInstall\` | Toolkit copied to the Desktop |
| `Images\` | Wizard icons and the wallpaper |

AME Wizard runs the actions with TrustedInstaller rights unless an action says otherwise. Most actions ignore errors: if something does not exist on your Windows build, it is skipped.

### Order of execution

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
| 11 | `16-ui` | all profiles |
| 12 | `17-edge` | all profiles |
| 13 | `18-updates` | Tiny |
| 14 | `19-wallpaper` | all profiles |
| 15 | `24-shrink` | Tiny |
| 16 | `40-networking`, `41-gaming` | all profiles |
| 17 | `42-timer` | Tiny, Lite |
| 18 | `50-browser` | when a browser is chosen |
| 19 | `60-postinstall` | all profiles |
| 20 | `72-compact` | Tiny, Lite |
| 21 | `70-final` | all profiles |

## Requirements and supported builds

- Windows 10 or Windows 11, x64, on a supported build.
- [AME Wizard](https://ameliorated.io).
- The wizard checks: an **internet** connection, the Windows Security protection **toggles switched off**, **no third-party antivirus**, and the PC **plugged in**.
- A backup of your files. For anti-cheat games: TPM 2.0, Secure Boot, virtualization and IOMMU enabled in the BIOS, as the game requires.

| Family | Builds listed in the playbook |
| --- | --- |
| Windows 10 21H2, 22H2 | 19044, 19045 |
| Windows 11 21H2 | 22000 |
| Windows 11 22H2, 23H2 | 22621, 22631, 23620 |
| Windows 11 24H2 | 26100 |
| Windows 11 25H2 | 26200 |
| Windows 11 26H2 | 26300 |
| Windows 11 26H1 and insider range | 27000, 27100, 27200, 27300, 27400, 27500, 27600, 27700, 27800, 27900, 28000 |

## Installing, upgrading and checking

### Install

1. Back up your files. A fresh Windows installation or a virtual machine snapshot is recommended.
2. Install Windows updates and restart.
3. Open AME Wizard and drag in the `.apbx`.
4. Choose your options and start. Keep the window open. Tiny takes longest because of its compression pass.
5. The PC restarts when the playbook finishes.

### Upgrading from 0.0.9

0.1.0 can be applied on top of 0.0.9. All actions of the new version run again. It does **not** switch back on what the earlier version removed or turned off. The one exception: on Lite or Standard with **Keep Defender**, settings that block anti-cheat software are removed (see `Restore-AntiCheat.ps1`). A PC that ran Tiny should be reinstalled before it is used for anti-cheat games.

### Check the result

The playbook writes `C:\AtomOS-Report.txt` before the last restart:

| Line | Meaning |
| --- | --- |
| C: free, C: used | Disk space after installation |
| Reserved storage | Whether Windows reserved storage is disabled |
| Pagefile, hiberfil.sys | Whether the paging and hibernation files exist |
| WinRE | Recovery environment state |
| CompactOS | Whether Windows system files are compressed |
| Memory compression | Windows memory compression state |
| Edge, OneDrive setup, Copilot packages | Whether the removals landed |
| App Installer, winget | Whether the package manager is available |
| Atom tasks | Number of scheduled tasks the playbook registered |
| NIC, NIC RSC | Network adapter driver and offload state |
| CPU top, Size lines | Busiest processes and large system folders |

The report matches English command output, so some lines show "unknown" on other display languages.

## Important warnings

These apply to **every profile** unless stated otherwise.

| Warning | Detail |
| --- | --- |
| **OneDrive files are deleted** | The folder `C:\Users\<name>\OneDrive` of every user is deleted permanently, without the Recycle Bin. Anything not uploaded is lost. If OneDrive backup moved Desktop, Documents or Pictures into that folder, those go too. Copy your files elsewhere first. |
| **Restore points are deleted** | All shadow copies and restore points are removed. |
| **Old Windows and caches are deleted** | `Windows.old`, installer package cache (repair or uninstall of some runtimes and developer tools may fail), event logs, temporary files and update caches. |
| **Apps are removed by name pattern** | Includes installed apps whose package name matches, for example Spotify, Disney, Teams, Terminal, anything containing `Widget` or `Copilot`. On Tiny and Lite with Search unticked, also anything containing `AI.` (this includes OpenAI apps). |
| **Pinned items and shortcuts are cleared** | Taskbar pins, jump lists, recent items, and a list of Start menu shortcuts including Office. |
| **Microsoft Edge is removed** | Even if you choose no other browser. |
| **System identity is changed** | Registered owner and manufacturer become "Project Atom" and drive C: is renamed. |
| **Tiny is destructive** | No Defender, Store, paging file or recovery environment, and Windows Update is removed permanently. Windows component files are deleted. Going back needs a Windows reinstall. |
| **Security is reduced** | Elevation prompts are silent on Tiny and Lite. Tiny also turns off CPU mitigations and virtualization-based security. Removing Defender cannot be undone by the playbook. |

## Wizard options

### Page 1: profile (default: Lite)

| Option | Summary |
| --- | --- |
| **Tiny: fastest, no Valorant or FACEIT** | Maximum removal and lowest resource use |
| **Lite: recommended** | Daily driver with the latency settings |
| **Standard: least changes** | The shared removals and tweaks only, without the latency stack |

### Page 2: browser (default: Brave)

| Option | Effect |
| --- | --- |
| None | No browser is installed. Edge is still removed |
| Brave, Firefox, Chrome | Installed silently with winget, or with the vendor installer if winget fails |

You can skip this page if a browser other than Edge is already installed.

### Page 3: features to keep (default: all unticked)

On Tiny and Lite an unticked box turns the feature off. Standard keeps all three whatever you choose.

| Option | Ticked | Unticked (Tiny, Lite) |
| --- | --- | --- |
| Bluetooth | Bluetooth services, radio switch and pairing stay | All Bluetooth services and drivers, the radio switch service and the pairing flow are disabled |
| Printing | Print spooler, scanning and printer setup stay | Spooler, scan, print and printer setup services are disabled (Print to PDF stops too) |
| Windows Search | Search and indexing stay | Search service disabled, search app packages removed, Windows 11 search host blocked, Store apps stopped from running in the background |

Device setup (`DsmSvc`) is disabled only when both Bluetooth and Printing are unticked.

### Page 4: Store and Xbox (default: Keep)

| Option | Effect |
| --- | --- |
| Keep Store and Xbox | Store, Xbox apps and Game Bar stay. Lite turns off background recording |
| Remove Store and Xbox | Removes Store, Xbox apps, Game Bar, game capture and Game Mode and disables the Xbox services. On Tiny and Lite, Microsoft account sign-in inside apps stops working (affects Game Pass and Minecraft). Standard switches the sign-in and Store install services back to manual at the end |

Tiny always removes them.

### Page 5: Defender (default: Keep)

| Option | Effect |
| --- | --- |
| Keep Defender | Defender, SmartScreen and the Windows Security app stay (Lite, Standard) |
| Remove Defender | Defender services, drivers, tasks and SmartScreen are removed |

Tiny always removes Defender. After a Keep install, switch the protection toggles you turned off for the requirement back on.

## The profiles in detail

### What every profile does

- Disables telemetry, diagnostics, sync and many rarely used services. This includes Remote Desktop, mobile hotspot and connection sharing, smart cards and phone services.
- Removes preinstalled apps, including Photos, Calculator, Snipping Tool, Camera, Paint, Terminal, media codecs, widgets, Teams, Outlook, Copilot and Recall packages.
- Removes OneDrive and Microsoft Edge.
- Applies privacy settings: no advertising ID, suggestions, location, activity history, clipboard history, web search in Start, biometrics (Windows Hello fingerprint and face) or AI data collection.
- Applies performance basics: fewer visual effects, no mouse acceleration, fastest key repeat, shorter shutdown waits.
- Cleans the taskbar and Start menu, shows file extensions and hidden files, switches to dark mode, turns notification pop-ups off, restores the classic Windows 11 right-click menu.
- Tunes TCP/IP, SMB and network adapter power features.
- Replaces the wallpaper and lock screen picture.
- Disables reserved storage and runs a deep disk cleanup.
- Copies the post-install toolkit to the Desktop.

### Tiny

**For:** a dedicated gaming or minimal machine where Windows features and recovery do not matter. **Not for:** Valorant or FACEIT, WSL, Docker, Hyper-V.

Everything above, plus:

| Area | Change |
| --- | --- |
| Removed | Defender (with drivers and program folders), Microsoft Store, Xbox, Game Bar, WordPad, IE mode, PowerShell ISE |
| Windows Update | Removed permanently: services and tasks deleted, update programs blocked, settings page hidden, no update servers or driver downloads. Windows Installer, DISM and background transfer stay, so EXE and MSI installers work. Delivery Optimization off |
| Security | Virtualization-based security, Memory Integrity, driver blocklist, early-launch anti-malware, SEHOP, XFG and Spectre/Meltdown mitigations off |
| Hypervisor | Off |
| Memory and disk | SysMain, memory compression and page combining off, no paging file, no crash dumps, no hibernation, CompactOS plus LZX compression, component store trimmed, Storage Sense and automatic maintenance off |
| Recovery | Recovery environment disabled and deleted, System Restore off |
| Input and display | Smaller mouse and keyboard queues, keyboard thread priority raised, legacy exclusive fullscreen preferred |
| Latency stack | All of it (see below) |

### Lite (recommended)

**For:** a daily gaming PC that should still update and stay recoverable by reinstall. Supports anti-cheat games with Keep Defender.

Everything every profile does, plus:

| Area | Change |
| --- | --- |
| Latency stack | All of it (see below) |
| Windows Update | Notifies before downloading, no forced restart, feature updates deferred 365 days, quality updates 7 days, no driver updates |
| Restored services | Time sync, drive optimisation, Windows biometric service, update repair service, brightness service |
| Recovery | Recovery environment kept. System Restore, Volume Shadow Copy and hibernation off |
| Diagnostics | Automatic memory dumps, no automatic restart after a blue screen, boot failures shown |
| Security | Silent elevation prompts. Virtualization-based security and Memory Integrity left to Windows |
| Compression | CompactOS |
| Game Bar | Background recording off when Store and Xbox are kept |

### The latency stack (Tiny and Lite)

| Group | What it does |
| --- | --- |
| Timer | A 0.5 ms system timer program starts at logon; Windows is told to honour timer requests globally |
| Scheduler | Multimedia scheduler favours games, network throttling off, services grouped into fewer processes |
| Memory | Kernel stays pageable, large file cache off, identical memory pages combined (Lite) |
| Power | CPU cores stay unparked, PCIe, USB, SATA and NVMe power saving off, power throttling and modern standby off. On PCs without a battery the screen and system never sleep |
| Graphics | GPU timeout 10 seconds with recovery on, hardware accelerated GPU scheduling on |
| Process priority | Higher priority for the font host, text input and shell infrastructure processes |
| Network | Interrupt moderation off |
| Fewer processes | Phone and nearby share, built-in VPN, folder sharing from this PC, data usage, notification and telemetry processes off |

### Standard

**For:** people who want the removals and privacy settings but no latency or power changes.

Everything every profile does, plus:

| Area | Change |
| --- | --- |
| Restored services | Volume Shadow Copy, time sync, drive optimisation, biometrics service, diagnostics policy, SysMain, themes, font cache and others (see Appendix A) |
| UAC | Windows default prompt on the secure desktop |
| Recovery | Recovery environment kept, System Restore switched on (existing points are still deleted by the cleanup) |
| Windows Update | Policies cleared, services restored, the update download and signature folders renamed so Windows rebuilds them |

Standard does not run the latency stack, the timer program or compression.

## Full profile comparison

| Feature | Tiny | Lite | Standard |
| --- | --- | --- | --- |
| Telemetry, ads, Copilot, Recall | removed | removed | removed |
| Preinstalled apps (Photos, Calculator, Camera, Snipping Tool, Terminal, codecs and more) | removed | removed | removed |
| OneDrive (including the local folder) | removed | removed | removed |
| Microsoft Edge | removed | removed | removed |
| Browser | your choice | your choice | your choice |
| Defender and SmartScreen | removed | your choice | your choice |
| Microsoft Store and Xbox | removed | your choice | your choice |
| Game capture (Game Bar recording) | off | Keep: manual only. Remove: off | Keep: unchanged. Remove: off |
| Game Mode | off | off if removed | off if removed |
| Notification pop-ups | off | off | off |
| Notification services | off | off | on |
| Windows Update | removed and blocked permanently | notify, deferred | Windows default |
| Elevation prompts (UAC) | silent | silent | Windows default |
| Virtualization-based security, Memory Integrity | off | Windows default | Windows default |
| SEHOP and XFG exploit protection | off | default | default |
| CPU mitigations | off | on | on |
| Hypervisor (WSL2, Docker, Hyper-V) | off | available | available |
| Anti-cheat games (Valorant, FACEIT) | not supported | with Keep Defender | with Keep Defender |
| Paging file | none | Windows managed | Windows managed |
| Crash dumps | off | automatic | automatic |
| Hibernation and Fast Startup | off | off | unchanged |
| Recovery environment | removed | kept | kept |
| Existing restore points | deleted | deleted | deleted |
| New restore points | off | off | switched on, but the cleanup sets their disk space to zero |
| Volume Shadow Copy service | disabled | disabled | manual |
| Time synchronisation | disabled | automatic | automatic |
| SysMain (prefetching) | disabled | on (page combining switches it on) | automatic |
| Memory page combining | off | on | unchanged |
| Windows Search | off unless ticked | off unless ticked | kept |
| Bluetooth | off unless ticked | off unless ticked | kept |
| Printing | off unless ticked | off unless ticked | kept |
| Built-in VPN | off | off | available |
| Nearby share and phone services | off | off | services kept (Phone Link app removed) |
| Sharing this PC's folders and printers | off | off | available |
| Remote Desktop, mobile hotspot, smart cards | off | off | off |
| Clipboard history, location, Windows Hello biometrics | off | off | off |
| Background Store apps | blocked; enforced by policy if Search unticked | same as Tiny | blocked by user setting |
| 0.5 ms timer program | yes | yes | no |
| Power saving | off | off | unchanged |
| Delivery Optimization | off | unchanged | unchanged |
| Reserved storage | off | off | off |
| Compression | CompactOS + LZX | CompactOS | none |
| WordPad, IE mode, PowerShell ISE | removed | kept | kept |
| Windows component store | cleaned, reset and trimmed | cleaned and reset | cleaned |

## All tweaks explained

The exact keys, values and conditions for every item are in [Appendix B](#appendix-b-every-action).

### Services (`10-services`, all profiles)

| Group | What is turned off or changed | Why |
| --- | --- | --- |
| Telemetry and diagnostics | Connected user experiences, error reporting, diagnostic policy and hosts, performance logs, troubleshooting | Stops data collection and background diagnosis |
| Cloud and sync | Account sync, clipboard sync, cloud backup, data sharing | No background syncing |
| System | SysMain, link tracking, media sharing, mixed reality, sensors, maps, retail demo, parental controls, Remote Desktop, time services | Fewer background processes |
| Network | Device discovery, connection sharing, SMS routing, distributed transactions, NetBIOS helper | Smaller network footprint |
| Phone and smart cards | Telephony, location, smart card services | Rarely needed on a desktop |
| Other | Backup, shadow copies, update repair, wallet, peer networking, defragmentation and more | Fewer background processes |
| Notifications | Notification services (Tiny and Lite) | Fewer processes |
| Elevation prompts | Silent elevation (Standard restores the default) | No prompts during use |
| Reserved storage | Disabled | Frees several GB |

### Apps and OneDrive (`11-appx`, all profiles)

Removes the packages listed in Appendix B, clears the Start menu and search caches, marks removed apps as deprovisioned so they are not offered again, stops OneDrive, sets the policy that disables file sync and deletes the OneDrive installer. The package manager (App Installer, winget) is kept.

### Privacy (`14-privacy`, all profiles)

| Group | Effect |
| --- | --- |
| Telemetry and advertising | Diagnostic data at the lowest level, no inventory or application telemetry, no advertising ID |
| Suggestions | No tips, suggested apps, Spotlight content or silent app installs |
| Location and permissions | Location off. The app permission policies are set to 0, which leaves camera, microphone and similar permissions to the user |
| Logging and feedback | Diagnostic loggers off, error reporting off, no feedback requests |
| History | No activity history, clipboard history or cross-device clipboard |
| Input | Windows Ink workspace, typing and inking data collection off |
| Search | Cortana, web results and cloud search off |
| Other | Wi-Fi Sense off, biometrics off, online "open with" and sharing off, Windows Backup off |
| AI | Copilot, AI data collection and AI analytics off |
| Components | Steps Recorder and Windows Media Player removed |

### Performance basics (`15-performance`, all profiles)

| Tweak | Effect |
| --- | --- |
| Processor scheduling value 38 | Favours the foreground program |
| Background apps off | Store apps do not run when closed |
| Visual effects | Animations, shadows, window previews and full window dragging reduced |
| Menus and shutdown | No menu delay, shorter hang and close timeouts, programs closed automatically at shutdown (unsaved work can be lost) |
| Startup | Startup program and search indexing delays removed |
| Mouse and keyboard | Acceleration off, fastest key repeat, shorter input queues |
| Graphics | GPU throttling off; an NVIDIA HDCP value is written (protected video playback can be affected) |

### Store and Xbox removal (`12-store-xbox`)

Stops Store and Xbox processes, keeps the app deployment and license services available for winget, disables Store, wallet, Xbox, capture and account token services, removes the packages and their files, sets Store policies, removes Store tasks, and turns off Game Bar, Game DVR and Game Mode.

### Defender removal (`13-defender`)

Stops Defender processes, removes its services and filter drivers, scheduled tasks, context menu and startup entries and the Security app, sets policies that disable protection, turns off SmartScreen, Smart App Control and sample submission, and deletes program files. Tiny additionally turns off Memory Integrity, the vulnerable driver blocklist, early-launch anti-malware, SEHOP and XFG, and deletes drivers and folders.

### Latency stack (`23-tuned`, Tiny and Lite)

| Group | Tweak and effect |
| --- | --- |
| Boot | Removes the forced platform clock; data execution prevention set to its opt-in default |
| Timer | Global timer resolution requests allowed (a Windows 11 behaviour) |
| Multimedia scheduler | 10% of CPU reserved for background work, network throttling off, lazy mode off, games given high GPU, CPU and disk priority |
| Service hosting | Services share host processes, which lowers the process count |
| Memory | Kernel pageable, large system cache off, page combining on (Lite) |
| Power | Minimum CPU 5%, maximum 100%, core parking off, PCIe link power saving off, power throttling, energy estimation, fast startup, modern standby and away mode off |
| Device power | USB selective suspend, PCIe, SATA and NVMe power saving off |
| Desktops | No standby, screen timeout or lid action when no battery is present |
| Graphics | Driver timeout 10 s with recovery, hardware GPU scheduling on |
| Priority | High priority for font host, text input and shell processes |
| Network | Interrupt moderation off |
| Tiny only | Virtualization-based security, Memory Integrity and Credential Guard off |
| Process floor | Connected devices, VPN, file server, data usage, inventory, health and AI services off; telemetry launcher programs blocked |
| Background apps | Denied by policy when Search is unticked |
| Game Bar writer | Disabled when Game Bar is removed |

### Tiny layer (`20-tiny`)

Hypervisor and CPU mitigations off, SysMain kept off (so no memory compression or page combining), hibernation off, paging file and crash dumps off, recovery environment and System Restore off, old Windows parts removed, component cleanup, Delivery Optimization, Storage Sense and automatic maintenance off, input tweaks, exclusive fullscreen preferred, maintenance tasks deleted.

### Lite layer (`21-light`)

Blocks the old Help window, restores a few services, keeps restore points and shadow copies off, turns hibernation off, turns off Game Bar background recording, sets the deferred update policy and the crash settings.

### Standard layer (`22-standard`)

Blocks the old Help window, restores services to Windows startup types, restores elevation prompts, switches System Restore on and restores crash settings.

### Anti-cheat support (`25-anticheat`)

On a PC that ran an earlier version, removes the settings that block anti-cheat software. Does nothing on a fresh install.

### Optional hardware (`30-toggles`)

Turns off Bluetooth, printing and search as described under [Wizard options](#wizard-options).

### Interface (`16-ui`, all profiles)

Hides the taskbar search box, Task View, Copilot, Chat, widgets and news; uses large, combined taskbar buttons; clears pinned items, jump lists and recent files; adjusts Explorer; turns notification pop-ups off; dark mode without transparency; classic context menu; hides the Recycle Bin icon; shows extensions and hidden files; removes some Start menu folders; shows battery percentage; keeps a PowerShell shortcut.

### Edge removal (`17-edge`, all profiles)

Stops and uninstalls Edge and its updater, removes packages, files, tasks and registry entries, sets policies that block reinstall and updates, deletes the Edge link handlers, places a placeholder file, blocks the folders with permissions and adds several Microsoft delivery and telemetry hosts to the hosts file. Because the updater is blocked, WebView2 may not install or update, and the hosts entries can affect Store or update downloads.

### Windows Update removal (`18-updates`, Tiny)

| Step | Effect |
| --- | --- |
| Policies | Automatic updates off, update server pointed at the PC itself, update access and settings page disabled, no driver downloads |
| Services | Update, orchestration, repair and health services disabled and deleted. Background transfer (BITS) set to manual |
| Tasks | Update task folders and the update health tools deleted |
| Programs | Update client, worker, repair, notification and upgrade programs are blocked from starting |

Kept on purpose: Windows Installer, the modules installer (DISM) and cryptographic services. Features that Windows downloads through Windows Update (for example .NET Framework 3.5, language packs and optional features) can no longer be installed online. There is no way back except reinstalling Windows.

### Wallpaper (`19-wallpaper`, all profiles)

Runs `WALLPAPER-APPLY.ps1` and disables Spotlight.

### Component trim (`24-shrink`, Tiny)

Deletes the stored copies of removed apps from `WindowsApps`, the app repository and `WinSxS`, plus update backup folders. Folders are matched by name pattern, which can include related Windows components. Cannot be undone without reinstalling.

### Network and system (`40-networking`, all profiles)

| Group | Effect |
| --- | --- |
| TCP/IP | Window scaling and timestamps option, time to live, retransmission, port and connection limits, keep-alive and discovery values |
| Name resolution | NetBIOS point-to-point mode, multicast name resolution off |
| File sharing | SMB buffer and throttling values, opportunistic locks off, SMB1 off, administrative shares off |
| TCP stack commands | Global settings through `netsh`, CTCP congestion control |
| Adapter | Interrupt moderation, energy saving, wake-on-LAN, flow control and offload coalescing off; receive side scaling on |
| System | Shutdown timeouts, status messages, power-off at shutdown |
| Interface | Explorer, notification, dark mode and context menu settings repeated |

### Gaming buffers (`41-gaming`, all profiles)

Sets socket receive and send buffers to 16 KB and fast-path thresholds to 1 KB.

### Timer (`42-timer`, Tiny and Lite)

Copies `SetTimerResolution.exe` to `C:\Windows\Atom`, registers a logon task that requests 0.5 ms, starts it, and removes it again if it uses more than 5% CPU. On Windows 10 version 2004 and later a timer request mainly affects the requesting program; the global setting applies to Windows 11.

### Browser (`50-browser`)

Runs `Install-Browser.ps1` for the chosen browser.

### Toolkit (`60-postinstall`)

Copies the `PostInstall` folder to the Desktop.

### Compression (`72-compact`)

CompactOS compresses Windows system files (Tiny, Lite). Tiny then applies LZX compression to Windows, Program Files and ProgramData, which takes 30 to 60 minutes.

### Final stage (`70-final`)

Resets the component store (Tiny, Lite), runs `CLEANUP.ps1`, repairs Windows Update on Standard, deletes temporary files and logs, disables telemetry and maintenance tasks (and update tasks on Tiny), sets telemetry opt-out variables, refreshes policy, blocks automatic reinstall of Outlook, Copilot and Dev Home (Tiny, Lite), writes owner information, renames drive C:, re-registers winget if needed, removes broken shortcuts, writes the report and restarts Explorer.

## Scripts that run during installation

### CLEANUP.ps1 (all profiles; Tiny runs it a second time with extra switches)

1. Uninstalls OneDrive and deletes its program data, registry entries, tasks and **every user's `OneDrive` folder**.
2. Uninstalls Edge silently and deletes its folders.
3. Runs Disk Cleanup, then deletes `Windows.old`, upgrade folders, setup logs, kernel reports, the update download folder, the package cache and error reports.
4. Deletes all shadow copies and restore points and sets restore point space to zero.
5. Removes Calculator.
6. Clears event logs and cleans system log, cache and temporary folders.
7. Removes optional features: math recognizer, text recognition, speech, handwriting, face sign-in, wallpapers, Quick Assist, Steps Recorder, Media Player.
8. Cleans the Windows component store.
9. Turns off last-access timestamps and short file names.

With the extra switches (Tiny): resets the component store, removes the recovery environment, paging files, hibernation and reserved storage.

### WALLPAPER-APPLY.ps1

Converts the AtomOS picture, replaces the system wallpapers and lock screen picture, edits the default theme, applies the wallpaper for each user, turns off Spotlight, removes Start menu folders and pinned items, and deletes a list of Start menu shortcuts (inbox apps and Office).

### Install-Browser.ps1

Skips if the browser exists. Otherwise installs it with winget. If that fails, runs the bundled Brave or Chrome installer, or downloads Mozilla's installer for Firefox, only when the file signature is valid. Everything is silent. The result is stored under `HKLM\SOFTWARE\Project Atom`.

### Restore-AntiCheat.ps1

Runs only when an earlier version was installed. Removes the old virtualization security, Memory Integrity, driver blocklist, SEHOP and XFG values, restores the hypervisor and early-launch boot settings, and undoes the Tiny update freeze. A value is only touched if it still holds what the playbook wrote. Run it with `-WhatIf` to list changes without making them.

### Copy-PostInstall.ps1

Copies the toolkit to the Desktop, merging into an existing folder.

## Post-install toolkit

Nothing in this folder runs automatically. Several items are third-party programs; read what a script does before running it.

### 0 Start

| Item | What it does |
| --- | --- |
| `1 Disable UAC.reg` | Turns User Account Control off completely |
| `2 Restore Point.lnk` | Opens System Protection |
| `3 Uninstall Useless Apps.lnk` | Opens the installed apps list |
| `4 AutoDeleteTemp.bat` | Deletes temporary files, browser and Discord caches and logs |
| `5 Disable Windows Hibernation.bat` | Turns off hibernation, Fast Startup and hybrid sleep |
| `6 Disable Windows Reserved Storage.bat` | Turns off reserved storage |
| `7 Disable Paging File - DONT USE.bat` | Removes the paging file (asks first; can cause crashes) |
| `10 Enable Paging File ... .bat` | Creates a 4 to 16 GB paging file and restarts |

### 1 Tweaks

| Folder or item | What it does |
| --- | --- |
| `0 SHORTCUTS TO SETTINGS` | Shortcuts to common Windows settings |
| `1 Regs\BCDEditAdvanced.bat` | Hypervisor off, page combining off, high performance plan, boot timer settings, AMD low power state off |
| `1 Regs` registry files | Game scheduling priority, print priority, port thread priority, system responsiveness, disable fullscreen optimisations and Game Bar, disable driver searching, disable hibernation |
| `2 GPU\Amd` | AMD optimiser script (also disables the AMD External Events service, which FreeSync may need), low power state and tessellation settings, MoreClockTool, MorePowerTool, RadeonMod, Radeon Software Slimmer |
| `2 GPU\Intel` | Intel graphics registry script (turns off GPU timeout recovery) and reference pictures |
| `2 GPU\Nvidia` | NVCleanstall, Profile Inspector with a profile, display container on and off scripts, context menu scripts, maximum performance state script, optimiser that stops NVIDIA background and telemetry services |
| `2 GPU\RunME.reg` | Graphics scheduler values, GPU energy driver off |
| `3 remove edge` | Two extra Edge removal programs |
| `4 windows-defender-remover-main` | Third-party Defender and security component remover |
| `5 Processes` | Scripts that restrict app permissions, Office telemetry and tasks, and one that disables many services including Windows Update, printing and search |
| `6 Compact\Compact.cmd` | LZX compression of Windows and program folders |
| `7 Others` | Switches for Alt-Tab style, large system cache, lock screen, Quick Access, run with priority menu, shortcut text, volume flyout |

### 2 Tools

7-Zip, WinUtil shortcut (downloads and runs an online script as administrator), Winaero Tweaker, O&O ShutUp10, WPD, Device Cleanup, MSI Utility, Unpark CPU, Power Settings Explorer, Autoruns, Process Explorer, StartAllBack.

### 3 Reverts

See [Undoing changes](#undoing-changes).

### 4 Essentials and Advanced

| Item | What it does |
| --- | --- |
| `4 Essentials\Browsers Installers` | Brave, Edge, Firefox and Chrome installers |
| `Advanced\PowerPlans` | Collection of power plan files (`.pow`) and a script that lets you import them by double-click |
| `Advanced\TimerResolution` | Global timer registry file, timer program, sleep measuring tool, benchmark script, notes and a latency checker |
| `AtomToolBox-Setup-0.2.5.exe` | AtomToolBox installer (not installed automatically) |

## Undoing changes

There is no full uninstall. A Windows reinstall is the only complete way back.

| Script in `PostInstall\3 Reverts` | Restores |
| --- | --- |
| `restore-lean-services.bat` | Phone and nearby share, VPN, folder sharing, data usage, notification services, background apps, search host block, telemetry launcher blocks, System Restore and hibernation |
| `uncompact.bat` | Turns CompactOS off |
| `timer.bat` | Removes the timer program and task |
| `bluetooth.bat` | Bluetooth support and audio gateway services |
| `printer.bat` | Print spooler |
| `winsearch.bat`, `search-store.bat` | Search service; Store related services, policies and a Store installer |
| `sysmain.bat`, `qwave.bat` | SysMain; quality audio video service |
| `Telemetry.bat`, `Geolocation.bat`, `Phone.bat` | Telemetry, location and phone services |
| `clipboard.bat` | Clipboard history |
| `HyperV.bat` | Hyper-V guest services |
| `Fix Network Icon ... .bat`, `Fix WiFi.bat` | Network and Wi-Fi services |
| `Enable NVIDIA Control Panel.bat`, `Enable Webcam.bat` | NVIDIA container; webcam drivers |

The paging file script is in `0 Start`. Removed apps, Defender, Edge, deleted files and the trimmed component store are not restored by any script.

## Build and check tools

| File | Purpose |
| --- | --- |
| `tools\check-options.ps1` | Checks wizard options, page limits, task references and script syntax |
| `tools\build_apbx.ps1` | Runs the check and packs the `.apbx` with 7-Zip |
| `tools\measure.ps1` | Records processes, services, RAM and disk on an installed PC |
| `tools\system-report.bat` | One file report of enabled and disabled services, RAM use and process count |

## Appendix A: every service

Startup type the playbook leaves behind. "unchanged" means the playbook does not touch it. A service that does not exist on your build is skipped.

| Service | Purpose | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| `AarSvc` | Voice activation | Disabled | Disabled | Disabled |
| `AJRouter` | AllJoyn router | Disabled | Disabled | Disabled |
| `AppIDSvc` | Application identity | Manual | Manual | Manual |
| `AppVClient` | Application virtualization | Disabled | Disabled | Disabled |
| `AppXSvc` | App deployment | Manual | Manual if Store removed | Manual |
| `autotimesvc` | Cellular time | Disabled | Disabled | Disabled |
| `AutoTimeUpdater` | Time zone updater (not present on most builds) | Disabled | Disabled | Disabled |
| `AxInstSV` | ActiveX installer | Disabled | Disabled | Disabled |
| `BcastDVRUserService` | Game recording and broadcast | Disabled | Disabled if Store removed | Disabled if Store removed |
| `BITS` | Background file transfer | Manual | unchanged | Manual |
| `BluetoothAudioSvc` | Bluetooth audio (vendor) | Disabled if Bluetooth unticked | Disabled if Bluetooth unticked | unchanged |
| `BluetoothUserService` | Bluetooth per user | Disabled if Bluetooth unticked | Disabled if Bluetooth unticked | unchanged |
| `BTAGService` | Bluetooth audio gateway | Disabled if Bluetooth unticked | Disabled if Bluetooth unticked | unchanged |
| `BthA2dp` | Bluetooth stereo audio driver | Disabled if Bluetooth unticked | Disabled if Bluetooth unticked | unchanged |
| `BthAvctpSvc` | Bluetooth audio and video control | Disabled if Bluetooth unticked | Disabled if Bluetooth unticked | unchanged |
| `BthEnum` | Bluetooth enumerator driver | Disabled if Bluetooth unticked | Disabled if Bluetooth unticked | unchanged |
| `BthHFEnum` | Bluetooth hands-free driver | Disabled if Bluetooth unticked | Disabled if Bluetooth unticked | unchanged |
| `BthLEEnum` | Bluetooth low energy driver | Disabled if Bluetooth unticked | Disabled if Bluetooth unticked | unchanged |
| `BthMini` | Bluetooth radio driver | Disabled if Bluetooth unticked | Disabled if Bluetooth unticked | unchanged |
| `BTHMODEM` | Bluetooth modem driver | Disabled if Bluetooth unticked | Disabled if Bluetooth unticked | unchanged |
| `BthRadUsb` | Bluetooth USB radio driver | Disabled if Bluetooth unticked | Disabled if Bluetooth unticked | unchanged |
| `bthserv` | Bluetooth support | Disabled if Bluetooth unticked | Disabled if Bluetooth unticked | unchanged |
| `camsvc` | Camera and microphone permission service | Manual | Manual | Manual |
| `cbdhsvc` | Clipboard history and sync | Disabled | Disabled | Disabled |
| `CDPSvc` | Connected devices (nearby share, phone) | Disabled | Disabled | unchanged |
| `CDPUserSvc` | Connected devices per user | Disabled | Disabled | unchanged |
| `ClipSVC` | Store client licenses | Manual | Manual if Store removed | Manual |
| `CloudBackupRestoreSvc` | Cloud backup and restore | Disabled | Disabled | Disabled |
| `CloudIdSvc` | Cloud identity | Disabled | Disabled | Disabled |
| `CryptSvc` | Cryptographic services | unchanged | unchanged | Automatic |
| `defragsvc` | Drive optimisation | Disabled | Manual | Manual |
| `DevicesFlowUserSvc` | Device pairing flows | Disabled if Bluetooth unticked | Disabled if Bluetooth unticked | unchanged |
| `diagnosticshub.standardcollector.service` | Diagnostics data collector | Disabled | Disabled | Disabled |
| `diagsvc` | Diagnostic execution | Disabled | Disabled | Disabled |
| `DiagTrack` | Connected user experiences and telemetry | Disabled | Disabled | Disabled |
| `DialogBlockingService` | Dialog blocking | Disabled | Disabled | Disabled |
| `DisplayEnhancementService` | Brightness and display enhancement | Disabled | Manual | Manual |
| `dmwappushservice` | Push message routing for diagnostics | Disabled | Disabled | Disabled |
| `DoSvc` | Delivery Optimization | Disabled | unchanged | unchanged |
| `DPS` | Diagnostic policy | Disabled | Disabled | Automatic |
| `DsmSvc` | Device setup manager | Disabled if Printing unticked and Bluetooth unticked | Disabled if Printing unticked and Bluetooth unticked | unchanged |
| `Dssvc` | Data sharing | Disabled | Disabled | Disabled |
| `DusmSvc` | Data usage | Disabled | Disabled | unchanged |
| `edgeupdate` | Edge update | Removed | Removed | Removed |
| `edgeupdatem` | Edge update (machine) | Removed | Removed | Removed |
| `embeddedmode` | Embedded mode | Disabled | Disabled | Disabled |
| `EventSystem` | COM+ event system | Manual | Manual | Manual |
| `FontCache` | Font cache | Manual | Manual | Manual |
| `GraphicsPerfSvc` | Graphics performance monitor | Disabled | Disabled | Disabled |
| `icssvc` | Mobile hotspot | Disabled | Disabled | Disabled |
| `InstallService` | Store install service | Disabled | Disabled if Store removed | Manual |
| `InventorySvc` | Inventory and compatibility | Disabled | Disabled | unchanged |
| `IpxlatCfgSvc` | IP translation | Disabled | Disabled | Disabled |
| `KtmRm` | Distributed transaction manager | Disabled | Disabled | Disabled |
| `LanmanServer` | Sharing this PC's files and printers | Disabled | Disabled | Manual |
| `LanmanWorkstation` | Access to network shares | Manual | Manual | Manual |
| `lfsvc` | Location | Disabled | Disabled | Disabled |
| `LicenseManager` | Store license manager | Manual | Manual | Manual |
| `lmhosts` | NetBIOS helper | Disabled | Disabled | Disabled |
| `LPTEnum` | Parallel port printer driver | Disabled if Printing unticked | Disabled if Printing unticked | unchanged |
| `MapsBroker` | Downloaded maps | Disabled | Disabled | Disabled |
| `McpManagementService` | Universal print management | Disabled if Printing unticked | Disabled if Printing unticked | unchanged |
| `MDCoreSvc` | Defender core service | Removed | Removed if Defender removed | Removed if Defender removed |
| `MessagingService` | Text messaging | Disabled | Disabled | Disabled |
| `Microsoft_Bluetooth_AvctpTransport` | Bluetooth control transport | Disabled if Bluetooth unticked | Disabled if Bluetooth unticked | unchanged |
| `Microsoft_Bluetooth_AvrcpTransport` | Bluetooth remote control transport | Disabled if Bluetooth unticked | Disabled if Bluetooth unticked | unchanged |
| `MicrosoftEdgeElevationService` | Edge elevation | Removed | Removed | Removed |
| `MicrosoftEdgeUpdateService` | Edge update service | Removed | Removed | Removed |
| `MixedRealityOpenXRSvc` | Mixed reality OpenXR | Disabled | Disabled | Disabled |
| `MSDTC` | Distributed transaction coordinator | Disabled | Disabled | Disabled |
| `MSiSCSI` | iSCSI initiator | Disabled | Disabled | Disabled |
| `msiserver` | Windows Installer | unchanged | unchanged | Manual |
| `MsKeyboardFilter` | Keyboard filter | Disabled | Disabled | Disabled |
| `MsSecCore` | Microsoft security core driver | Removed | Removed if Defender removed | Removed if Defender removed |
| `NdisWan` | Remote access network driver | Manual | Manual | Manual |
| `Ndu` | Network data usage driver | Disabled | Disabled | unchanged |
| `NetTcpPortSharing` | TCP port sharing | Disabled | Disabled | Disabled |
| `NVDisplay.ContainerLocalSystem` | NVIDIA display container (Control Panel) | Automatic | Automatic | Automatic |
| `OneSyncSvc` | Account data sync | Disabled | Disabled | Disabled |
| `p2pimsvc` | Peer identity | Disabled | Disabled | Disabled |
| `p2psvc` | Peer grouping | Disabled | Disabled | Disabled |
| `P9RdrService` | Plan 9 file redirector (WSL) | Disabled | Disabled | Disabled |
| `Parallel` | Parallel port driver | Disabled if Printing unticked | Disabled if Printing unticked | unchanged |
| `PcaSvc` | Program compatibility assistant | Disabled | Disabled | Disabled |
| `PeerDistSvc` | BranchCache | Disabled | Disabled | Disabled |
| `PenService` | Pen service | Disabled | Disabled | Disabled |
| `perceptionsimulation` | Perception simulation | Disabled | Disabled | Disabled |
| `PhoneSvc` | Phone service | Disabled | Disabled | Disabled |
| `PimIndexMaintenanceSvc` | Contact data indexing | Disabled | Disabled | Disabled |
| `pla` | Performance logs and alerts | Disabled | Disabled | Disabled |
| `PNRPsvc` | Peer name resolution | Disabled | Disabled | Disabled |
| `PrintDeviceConfigurationService` | Printer configuration | Disabled if Printing unticked | Disabled if Printing unticked | unchanged |
| `PrintNotify` | Printer notifications | Disabled if Printing unticked | Disabled if Printing unticked | unchanged |
| `PrintScanBrokerService` | Print and scan broker | Disabled if Printing unticked | Disabled if Printing unticked | unchanged |
| `printworkflowusersvc` | Print workflow | Disabled if Printing unticked | Disabled if Printing unticked | unchanged |
| `RasAcd` | Remote access auto dial driver | Disabled | Disabled | Disabled |
| `RasAuto` | Remote access auto connection | Disabled | Disabled | Disabled |
| `RasMan` | VPN and dial-up connections | Disabled | Disabled | unchanged |
| `RetailDemo` | Retail demo | Disabled | Disabled | Disabled |
| `RFCOMM` | Bluetooth serial protocol | Disabled if Bluetooth unticked | Disabled if Bluetooth unticked | unchanged |
| `RmSvc` | Radio and airplane mode | Disabled if Bluetooth unticked | Disabled if Bluetooth unticked | unchanged |
| `SCardSvr` | Smart card | Disabled | Disabled | Disabled |
| `ScDeviceEnum` | Smart card device enumeration | Disabled | Disabled | Disabled |
| `scfilter` | Smart card filter driver | Disabled | Disabled | Disabled |
| `SCPolicySvc` | Smart card removal policy | Disabled | Disabled | Disabled |
| `SecurityHealthService` | Windows Security health | Removed | Removed if Defender removed | Removed if Defender removed |
| `sedsvc` | Windows remediation (update repair) | Removed | unchanged | unchanged |
| `Semgrsvc` | Payments and NFC | Disabled | Disabled | Disabled |
| `Sense` | Defender advanced threat protection | Removed | Removed if Defender removed | Removed if Defender removed |
| `SensorDataService` | Sensor data | Disabled | Disabled | Disabled |
| `SensorService` | Sensor service | Disabled | Disabled | Disabled |
| `SensrSvc` | Sensor monitoring | Disabled | Disabled | Disabled |
| `SessionEnv` | Remote Desktop configuration | Disabled | Disabled | Disabled |
| `SgrmAgent` | System guard agent driver | Removed | Removed if Defender removed | Removed if Defender removed |
| `SgrmBroker` | System guard runtime monitor | Removed | Removed if Defender removed | Removed if Defender removed |
| `SharedAccess` | Internet connection sharing | Disabled | Disabled | Disabled |
| `SharedRealitySvc` | Spatial data sharing | Disabled | Disabled | Disabled |
| `ShellHWDetection` | AutoPlay hardware detection | Manual | Manual | Automatic |
| `SmsRouter` | SMS router | Disabled | Disabled | Disabled |
| `SpatialGraphFilter` | Spatial mapping | Disabled | Disabled | Disabled |
| `spectrum` | Windows perception | Disabled | Disabled | Disabled |
| `Spooler` | Print spooler | Disabled if Printing unticked | Disabled if Printing unticked | unchanged |
| `SSDPSRV` | Network device discovery | Disabled | Disabled | Disabled |
| `SstpSvc` | SSTP VPN | Disabled | Disabled | unchanged |
| `StateRepository` | App state repository | unchanged | unchanged | Automatic |
| `stisvc` | Scanners and cameras (image acquisition) | Disabled if Printing unticked | Disabled if Printing unticked | unchanged |
| `svsvc` | Spot verifier | Disabled | Disabled | Disabled |
| `SysMain` | Prefetching and memory optimisation | Disabled | Disabled, then switched back on by page combining | Automatic |
| `TapiSrv` | Telephony | Disabled | Disabled | Disabled |
| `Telemetry` | Vendor telemetry service | Disabled | Disabled | Disabled |
| `terminpt` | Remote Desktop input driver | Disabled | Disabled | Disabled |
| `TermService` | Remote Desktop | Disabled | Disabled | Disabled |
| `Themes` | Visual themes | Manual | Manual | Automatic |
| `TokenBroker` | Microsoft account sign-in for apps | Disabled | Disabled if Store removed | Manual |
| `TrkWks` | Distributed link tracking | Disabled | Disabled | Disabled |
| `TroubleshootingSvc` | Recommended troubleshooting | Disabled | Disabled | Disabled |
| `TrustedInstaller` | Windows modules installer | unchanged | unchanged | Manual |
| `TsUsbGD` | Remote Desktop USB driver | Disabled | Disabled | Disabled |
| `tzautoupdate` | Automatic time zone | Disabled | Disabled | Disabled |
| `uhssvc` | Update health tools | Removed | unchanged | unchanged |
| `UmRdpService` | Remote Desktop port redirector | Disabled | Disabled | Disabled |
| `UnistoreSvc` | User data storage | Disabled | Disabled | Disabled |
| `usbprint` | USB printer driver | Disabled if Printing unticked | Disabled if Printing unticked | unchanged |
| `UserDataSvc` | User data access | Disabled | Disabled | Disabled |
| `UsoSvc` | Update orchestrator | Removed | unchanged | Automatic |
| `VacSvc` | Mixed reality audio | Disabled | Disabled | Disabled |
| `VaultSvc` | Credential manager | Manual | Manual | Manual |
| `VSS` | Volume Shadow Copy (restore points, backups) | Disabled | Disabled | Manual |
| `W32Time` | Time synchronisation | Disabled | Automatic | Automatic |
| `WaaSMedicSvc` | Windows Update repair | Removed | Manual | Manual |
| `WalletService` | Wallet | Disabled | Disabled | Disabled |
| `WarpJITSvc` | Software graphics compiler | Disabled | Disabled | Disabled |
| `wbengine` | Block level backup | Disabled | Disabled | Disabled |
| `WbioSrvc` | Windows biometrics | Disabled | Manual | Manual |
| `WdBoot` | Defender boot driver | Removed | Removed if Defender removed | Removed if Defender removed |
| `WdFilter` | Defender file filter driver | Removed | Removed if Defender removed | Removed if Defender removed |
| `WdiServiceHost` | Diagnostic service host | Disabled | Disabled | Disabled |
| `WdiSystemHost` | Diagnostic system host | Disabled | Disabled | Disabled |
| `WdNisSvc` | Defender network inspection | Removed | Removed if Defender removed | Removed if Defender removed |
| `webthreatdefsvc` | Web threat defense | Removed | Removed if Defender removed | Removed if Defender removed |
| `webthreatdefusersvc` | Web threat defense (user) | Removed | Removed if Defender removed | Removed if Defender removed |
| `Wecsvc` | Event collector | Disabled | Disabled | Disabled |
| `WEPHOSTSVC` | Encryption provider host | Disabled | Disabled | Disabled |
| `wercplsupport` | Problem reports control panel | Disabled | Disabled | Disabled |
| `WerSvc` | Windows error reporting | Disabled | Disabled | Disabled |
| `whesvc` | Windows health and optimised experiences | Disabled | Disabled | unchanged |
| `WinDefend` | Microsoft Defender antivirus | Removed | Removed if Defender removed | Removed if Defender removed |
| `wisvc` | Windows Insider service | Disabled | Disabled | Disabled |
| `wmiApSrv` | WMI performance adapter | Disabled | Disabled | Manual |
| `WMPNetworkSvc` | Media Player network sharing | Disabled | Disabled | Disabled |
| `WpcMonSvc` | Parental controls | Disabled | Disabled | Disabled |
| `WPDBusEnum` | Portable device enumerator | Disabled | Disabled | Disabled |
| `WpnService` | Notification platform | Disabled | Disabled | unchanged |
| `WpnUserService` | Per-user notifications | Disabled | Disabled | unchanged |
| `WSAIFabricSvc` | Windows AI fabric | Disabled | Disabled | unchanged |
| `WSearch` | Windows Search indexing | Disabled if Search unticked | Disabled if Search unticked | unchanged |
| `WSService` | Windows Store service (older builds) | Disabled | Disabled if Store removed | Disabled if Store removed |
| `wuauserv` | Windows Update | Removed | unchanged | Manual |
| `XblAuthManager` | Xbox sign-in | Disabled | Disabled if Store removed | Disabled if Store removed |
| `XblGameSave` | Xbox cloud saves | Disabled | Disabled if Store removed | Disabled if Store removed |
| `XboxGipSvc` | Xbox accessory management | Disabled | Disabled if Store removed | Disabled if Store removed |
| `XboxNetApiSvc` | Xbox networking | Disabled | Disabled if Store removed | Disabled if Store removed |

## Appendix B: every action

In execution order. "yes" always runs for that profile, "-" never, and "if ..." depends on your wizard choices. Progress messages are not listed.

### Preparation (`main.yml`, 12 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Command | Record the Windows build and whether the playbook ran before | yes | yes | yes |
| Process | stop `explorer` | yes | yes | yes |
| Process | stop `SearchApp` | yes | yes | yes |
| Process | stop `SearchHost` | yes | yes | yes |
| Process | stop `RuntimeBroker` | yes | yes | yes |
| Process | stop `TextInputHost` | yes | yes | yes |
| Process | stop `ShellExperienceHost` | yes | yes | yes |
| Process | stop `backgroundTaskHost` | yes | yes | yes |
| Process | stop `Widgets` | yes | yes | yes |
| Process | stop `MicrosoftEdge*` | yes | yes | yes |
| Process | stop `msedge` | yes | yes | yes |
| Process | stop `OneDrive` | yes | yes | yes |

</details>

### Services (`10-services.yml`, 119 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Service | `camsvc` set to Manual | yes | yes | yes |
| Service | `DiagTrack` set to Disabled | yes | yes | yes |
| Service | `dmwappushservice` set to Disabled | yes | yes | yes |
| Service | `WpnService` set to Disabled | yes | yes | - |
| Service | `WpnUserService` set to Disabled | yes | yes | - |
| Service | `diagnosticshub.standardcollector.service` set to Disabled | yes | yes | yes |
| Service | `diagsvc` set to Disabled | yes | yes | yes |
| Service | `WdiServiceHost` set to Disabled | yes | yes | yes |
| Service | `WdiSystemHost` set to Disabled | yes | yes | yes |
| Service | `WerSvc` set to Disabled | yes | yes | yes |
| Service | `wercplsupport` set to Disabled | yes | yes | yes |
| Service | `PcaSvc` set to Disabled | yes | yes | yes |
| Service | `Telemetry` set to Disabled | yes | yes | yes |
| Service | `pla` set to Disabled | yes | yes | yes |
| Service | `wmiApSrv` set to Disabled | yes | yes | yes |
| Service | `Wecsvc` set to Disabled | yes | yes | yes |
| Service | `DPS` set to Disabled | yes | yes | yes |
| Service | `TroubleshootingSvc` set to Disabled | yes | yes | yes |
| Service | `OneSyncSvc` set to Disabled | yes | yes | yes |
| Service | `Dssvc` set to Disabled | yes | yes | yes |
| Service | `DsSvc` set to Disabled | yes | yes | yes |
| Service | `CloudIdSvc` set to Disabled | yes | yes | yes |
| Service | `CloudBackupRestoreSvc` set to Disabled | yes | yes | yes |
| Service | `cbdhsvc` set to Disabled | yes | yes | yes |
| Service | `SysMain` set to Disabled | yes | yes | yes |
| Service | `Themes` set to Manual | yes | yes | yes |
| Service | `TrkWks` set to Disabled | yes | yes | yes |
| Service | `WMPNetworkSvc` set to Disabled | yes | yes | yes |
| Service | `VacSvc` set to Disabled | yes | yes | yes |
| Service | `UserDataSvc` set to Disabled | yes | yes | yes |
| Service | `UnistoreSvc` set to Disabled | yes | yes | yes |
| Service | `PimIndexMaintenanceSvc` set to Disabled | yes | yes | yes |
| Service | `spectrum` set to Disabled | yes | yes | yes |
| Service | `SpatialGraphFilter` set to Disabled | yes | yes | yes |
| Service | `SharedRealitySvc` set to Disabled | yes | yes | yes |
| Service | `SharedAccess` set to Disabled | yes | yes | yes |
| Service | `perceptionsimulation` set to Disabled | yes | yes | yes |
| Service | `MixedRealityOpenXRSvc` set to Disabled | yes | yes | yes |
| Service | `SensrSvc` set to Disabled | yes | yes | yes |
| Service | `SensorService` set to Disabled | yes | yes | yes |
| Service | `SensorDataService` set to Disabled | yes | yes | yes |
| Service | `svsvc` set to Disabled | yes | yes | yes |
| Service | `embeddedmode` set to Disabled | yes | yes | yes |
| Service | `WPDBusEnum` set to Disabled | yes | yes | yes |
| Service | `wisvc` set to Disabled | yes | yes | yes |
| Service | `WpcMonSvc` set to Disabled | yes | yes | yes |
| Service | `MapsBroker` set to Disabled | yes | yes | yes |
| Service | `RetailDemo` set to Disabled | yes | yes | yes |
| Service | `SessionEnv` set to Disabled | yes | yes | yes |
| Service | `TermService` set to Disabled | yes | yes | yes |
| Service | `UmRdpService` set to Disabled | yes | yes | yes |
| Service | `LicenseManager` set to Manual | yes | yes | yes |
| Service | `AutoTimeUpdater` set to Disabled | yes | yes | yes |
| Service | `tzautoupdate` set to Disabled | yes | yes | yes |
| Service | `W32Time` set to Disabled | yes | yes | yes |
| Service | `autotimesvc` set to Disabled | yes | yes | yes |
| Service | `MessagingService` set to Disabled | yes | yes | yes |
| Service | `Semgrsvc` set to Disabled | yes | yes | yes |
| Service | `WarpJITSvc` set to Disabled | yes | yes | yes |
| Service | `SSDPSRV` set to Disabled | yes | yes | yes |
| Service | `SmsRouter` set to Disabled | yes | yes | yes |
| Service | `IpxlatCfgSvc` set to Disabled | yes | yes | yes |
| Service | `NetTcpPortSharing` set to Disabled | yes | yes | yes |
| Service | `KtmRm` set to Disabled | yes | yes | yes |
| Service | `MSDTC` set to Disabled | yes | yes | yes |
| Service | `LanmanWorkstation` set to Manual | yes | yes | yes |
| Service | `LanmanServer` set to Manual | yes | yes | yes |
| Service | `lmhosts` set to Disabled | yes | yes | yes |
| Service | `NdisWan` set to Manual | yes | yes | yes |
| Service | `PhoneSvc` set to Disabled | yes | yes | yes |
| Service | `TapiSrv` set to Disabled | yes | yes | yes |
| Service | `lfsvc` set to Disabled | yes | yes | yes |
| Service | `SCardSvr` set to Disabled | yes | yes | yes |
| Service | `ScDeviceEnum` set to Disabled | yes | yes | yes |
| Service | `SCPolicySvc` set to Disabled | yes | yes | yes |
| Service | `scfilter` set to Disabled | yes | yes | yes |
| Service | `SEMgrSvc` set to Disabled | yes | yes | yes |
| Service | `AppVClient` set to Disabled | yes | yes | yes |
| Service | `AJRouter` set to Disabled | yes | yes | yes |
| Service | `AppIDSvc` set to Manual | yes | yes | yes |
| Service | `DialogBlockingService` set to Disabled | yes | yes | yes |
| Service | `MsKeyboardFilter` set to Disabled | yes | yes | yes |
| Service | `icssvc` set to Disabled | yes | yes | yes |
| Service | `ShellHWDetection` set to Manual | yes | yes | yes |
| Service | `defragsvc` set to Disabled | yes | yes | yes |
| Service | `FontCache` set to Manual | yes | yes | yes |
| Service | `MSiSCSI` set to Disabled | yes | yes | yes |
| Service | `PenService` set to Disabled | yes | yes | yes |
| Service | `P9RdrService` set to Disabled | yes | yes | yes |
| Service | `PNRPsvc` set to Disabled | yes | yes | yes |
| Service | `p2psvc` set to Disabled | yes | yes | yes |
| Service | `p2pimsvc` set to Disabled | yes | yes | yes |
| Service | `PeerDistSvc` set to Disabled | yes | yes | yes |
| Service | `RasAuto` set to Disabled | yes | yes | yes |
| Service | `RasAcd` set to Disabled | yes | yes | yes |
| Service | `terminpt` set to Disabled | yes | yes | yes |
| Service | `TsUsbGD` set to Disabled | yes | yes | yes |
| Service | `VSS` set to Disabled | yes | yes | yes |
| Service | `WaaSMedicSvc` set to Disabled | yes | yes | yes |
| Service | `WalletService` set to Disabled | yes | yes | yes |
| Service | `wbengine` set to Disabled | yes | yes | yes |
| Service | `WbioSrvc` set to Disabled | yes | yes | yes |
| Service | `WEPHOSTSVC` set to Disabled | yes | yes | yes |
| Service | `wdiservicehost` set to Disabled | yes | yes | yes |
| Service | `wdisystemhost` set to Disabled | yes | yes | yes |
| Service | `DisplayEnhancementService` set to Disabled | yes | yes | yes |
| Service | `VaultSvc` set to Manual | yes | yes | yes |
| Service | `EventSystem` set to Manual | yes | yes | yes |
| Service | `GraphicsPerfSvc` set to Disabled | yes | yes | yes |
| Service | `NVDisplay.ContainerLocalSystem` set to Automatic | yes | yes | yes |
| Service | `AxInstSV` set to Disabled | yes | yes | yes |
| Service | `AarSvc` set to Disabled | yes | yes | yes |
| Service | `cloudidsvc` set to Disabled | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System` : `EnableLUA` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System` : `ConsentPromptBehaviorAdmin` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System` : `PromptOnSecureDesktop` = `0` (REG_DWORD) | yes | yes | yes |
| Command | Disable reserved storage (DISM) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\ReserveManager` : `ShippedWithReserves` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\ReserveManager` : `MiscellaneousPolicy` = `0` (REG_DWORD) | yes | yes | yes |

</details>

### Apps and OneDrive (`11-appx.yml`, 205 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Command | Save the list of installed app packages for the later component trim | yes | yes | yes |
| App | remove packages matching `*Microsoft.Windows.SecureAssessmentBrowser*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.Windows.PeopleExperienceHost*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.WindowsCamera*` (family) | yes | yes | yes |
| App | remove packages matching `*MicrosoftWindows.Client.WebExperience*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.WidgetsPlatformRuntime*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.WindowsAlarms*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.WindowsMaps*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.MicrosoftStickyNotes*` (family) | yes | yes | yes |
| App | remove packages matching `*microsoft.windowscommunicationsapps*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.People*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.BingNews*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.BingWeather*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.MicrosoftSolitaireCollection*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.WindowsFeedbackHub*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.GetHelp*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.Getstarted*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.Todos*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.PowerAutomateDesktop*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.549981C3F5F10*` (family) | yes | yes | yes |
| App | remove packages matching `*MicrosoftCorporationII.QuickAssist*` (family) | yes | yes | yes |
| App | remove packages matching `*MicrosoftCorporationII.MicrosoftFamily*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.ZuneMusic*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.ZuneVideo*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.WindowsSoundRecorder*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.Windows.Photos*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.WindowsTerminal*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.WindowsTerminalPreview*` (family) | yes | yes | yes |
| App | remove packages matching `*Clipchamp.Clipchamp*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.Whiteboard*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.MicrosoftTeamsforSurfaceHub*` (family) | yes | yes | yes |
| App | remove packages matching `*MicrosoftCorporationII.MailforSurfaceHub*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.MicrosoftPowerBIForWindows*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.SkypeApp*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.MicrosoftOfficeHub*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.Office.Excel*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.Office.PowerPoint*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.Office.Word*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.Office.OneNote*` (family) | yes | yes | yes |
| App | remove packages matching `*OutlookForWindows*` (family) | yes | yes | yes |
| App | remove packages matching `*OutlookPWA*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.Microsoft3DViewer*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.Advertising*` (family) | yes | yes | yes |
| App | remove packages matching `*MixedReality.Portal*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.MSPaint*` (family) | yes | yes | yes |
| App | remove packages matching `*MicrosoftTeams*` (family) | yes | yes | yes |
| App | remove packages matching `*MSTeams*` (family) | yes | yes | yes |
| App | remove packages matching `*DevHome*` (family) | yes | yes | yes |
| App | unregister packages matching `*WindowsBackup*` (app) | yes | yes | yes |
| App | remove packages matching `*Flipgrid*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.YourPhone*` (family) | yes | yes | yes |
| App | remove packages matching `*MicrosoftWindows.CrossDevice*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.Windows.Ai.Copilot*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.Windows.Ai.Copilot.Provider*` (family) | yes | yes | yes |
| App | remove packages matching `*MicrosoftWindows.Client.AIX*` (family) | yes | yes | yes |
| App | remove packages matching `*MicrosoftWindows.Recall*` (family) | yes | yes | yes |
| App | remove packages matching `*CopilotChat*` (family) | yes | yes | yes |
| App | remove packages matching `*Disney*` (family) | yes | yes | yes |
| App | remove packages matching `*Spotify*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.WindowsCalculator*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.WindowsCalculator*` (app) | yes | yes | yes |
| App | remove packages matching `*Microsoft.Windows.DevHome*` (family) | yes | yes | yes |
| App | remove packages matching `*ScreenSketch*` (family) | yes | yes | yes |
| App | remove packages matching `*Copilot*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.Copilot*` (family) | yes | yes | yes |
| App | remove packages matching `*Windows.Copilot*` (family) | yes | yes | yes |
| App | remove packages matching `*Copilot*` (app) | yes | yes | yes |
| App | remove packages matching `*Microsoft.Copilot*` (app) | yes | yes | yes |
| App | remove packages matching `*Widget*` (family) | yes | yes | yes |
| App | remove packages matching `*WebExperience*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.MixedReality*` (family) | yes | yes | yes |
| App | remove packages matching `*NcsiUwpApp*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.AVCEncoderVideoExtension*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.AV1VideoExtension*` (family) | yes | yes | yes |
| App | remove packages matching `*MicrosoftWindows.UndockedDevKit*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.MPEG2VideoExtension*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.ApplicationCompatibilityEnhancements*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.HEIFImageExtension*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.HEVCVideoExtension*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.VP9VideoExtensions*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.WebpImageExtension*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.WebMediaExtensions*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.RawImageExtension*` (family) | yes | yes | yes |
| App | remove packages matching `*Edge.GameAssist*` (family) | yes | yes | yes |
| App | remove packages matching `*MicrosoftWindows.LKG.AccountsService*` (family) | yes | yes | yes |
| App | remove packages matching `*MicrosoftWindows.LKG.RulesEngine*` (family) | yes | yes | yes |
| App | remove packages matching `*MicrosoftWindows.LKG.TwinSxS*` (family) | yes | yes | yes |
| App | remove packages matching `*MicrosoftWindows.LKG.DesktopSpotlight*` (family) | yes | yes | yes |
| App | remove packages matching `*MicrosoftWindows.LKG.IrisService*` (family) | yes | yes | yes |
| App | remove packages matching `*MicrosoftWindows.LKG.SpeechRuntime*` (family) | yes | yes | yes |
| App | remove packages matching `*ContentDeliveryManager*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.ECApp*` (family) | yes | yes | yes |
| App | remove packages matching `*Windows.CBSPreview*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.Windows.AugLoop.CBS*` (family) | yes | - | - |
| App | remove packages matching `*Global.ExperienceExtensions*` (app) | yes | - | - |
| App | remove packages matching `*Microsoft.Lockapp*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.BioEnrollment*` (family) | yes | yes | yes |
| App | remove packages matching `*c5e2524a-ea46-4f67-841f-6a9465d9d515*` (family) | yes | yes | yes |
| App | remove packages matching `*F46D4000-FD22-4DB4-AC8E-4E1DDDE828FE*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.Windows.AssignedAccessLockApp*` (family) | yes | yes | yes |
| App | remove packages matching `*NarratorQuickStart*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.AsyncTextService*` (family) | yes | yes | yes |
| App | remove packages matching `*XGpuEjectDialog*` (family) | yes | yes | yes |
| App | remove packages matching `*ParentalControls*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.Windows.CallingShellApp*` (family) | yes | yes | yes |
| App | remove packages matching `*Livtop*` (family) | yes | yes | yes |
| App | remove packages matching `*InpApp*` (family) | yes | yes | yes |
| App | remove packages matching `*Speion*` (family) | yes | yes | yes |
| App | remove packages matching `*Voiess*` (family) | yes | yes | yes |
| App | remove packages matching `*Filons*` (family) | yes | yes | yes |
| App | remove packages matching `*CortanaUIFullTrustApp*` (app) | yes | yes | yes |
| App | remove packages matching `*DesktopSpotlight*` (app) | yes | yes | yes |
| App | remove packages matching `*IrisService*` (app) | yes | yes | yes |
| App | remove packages matching `*CopilotNudges*` (app) | yes | yes | yes |
| App | remove packages matching `*CrossDeviceResume*` (app) | yes | yes | yes |
| App | remove packages matching `*FamilyValueProp*` (app) | yes | yes | yes |
| App | remove packages matching `*PackageMetadata*` (app) | yes | yes | yes |
| App | remove packages matching `*Global.AppListBackup*` (app) | yes | yes | yes |
| App | remove packages matching `*Global.DesktopStickerEditor*` (app) | yes | yes | yes |
| App | remove packages matching `*Global.DesktopVisual*` (app) | yes | yes | yes |
| App | remove packages matching `*Global.LiveCaptionsDesktop*` (app) | yes | yes | yes |
| App | remove packages matching `*LogonWebHost*` (app) | yes | yes | yes |
| App | remove packages matching `*VisualAssist*` (app) | yes | yes | yes |
| App | remove packages matching `*Global.FeatureDiscoverability*` (app) | yes | yes | yes |
| App | remove packages matching `*Global.MicrosoftGraphRecentItemsManager*` (app) | yes | yes | yes |
| App | remove packages matching `*Global.PersonaCardManager*` (app) | yes | yes | yes |
| App | remove packages matching `*Global.RulesEngine*` (app) | yes | yes | yes |
| App | remove packages matching `*Global.WindowsMigration*` (app) | yes | yes | yes |
| App | remove packages matching `*Global.SpeechRecognizerExtension*` (app) | yes | yes | yes |
| App | remove packages matching `*Global.TwinSxS*` (app) | yes | yes | yes |
| App | remove packages matching `*Global.SpeechSynthesizerExtension*` (app) | yes | yes | yes |
| App | remove packages matching `*Global.ValueBanner*` (app) | yes | yes | yes |
| App | remove packages matching `*Global.WindowsPeopleExperience*` (app) | yes | yes | yes |
| App | remove packages matching `*Global.WsxPackManager*` (app) | yes | yes | yes |
| App | remove packages matching `*Global.BackupBanner*` (app) | yes | yes | yes |
| App | remove packages matching `*Global.VoiceAccessHost*` (app) | yes | yes | yes |
| App | remove packages matching `*Global.VoiceAccessPlugin*` (app) | yes | yes | yes |
| App | remove packages matching `*CrossDeviceResumeApp*` (app) | yes | yes | yes |
| App | remove packages matching `*Global.DragTray*` (app) | yes | yes | yes |
| App | remove packages matching `*Global.LockCanvas*` (app) | yes | yes | yes |
| App | remove packages matching `*Global.WidgetDataModel*` (app) | yes | yes | yes |
| App | remove packages matching `*Global.WidgetPicker*` (app) | yes | yes | yes |
| App | remove packages matching `*Global.WidgetViewUWP*` (app) | yes | yes | yes |
| App | remove packages matching `*Global.WidgetViewWinUI3*` (app) | yes | yes | yes |
| App | remove packages matching `*Global.wsw*` (app) | yes | yes | yes |
| App | remove packages matching `*MicrosoftWindows.Client.CoreAI*` (app) | yes | yes | yes |
| App | remove packages matching `*DesktopStickerEditorCentennial*` (app) | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.OneDrive_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\microsoft.microsoftskydrive_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.SkyDrive_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.OutlookForWindows_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.MSPaint_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.Windows.Photos_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.MicrosoftOfficeHub_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.MicrosoftSolitaireCollection_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.MicrosoftStickyNotes_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.BingNews_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.BingWeather_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.BingSearch_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.GetHelp_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.Getstarted_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.Todos_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.PowerAutomateDesktop_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\MicrosoftCorporationII.QuickAssist_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\MicrosoftCorporationII.MicrosoftFamily_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.WindowsAlarms_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.WindowsFeedbackHub_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.WindowsMaps_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.ZuneMusic_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.ZuneVideo_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.WindowsSoundRecorder_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.WindowsCamera_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Clipchamp.Clipchamp_yxz26nhyzhsrt` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.Whiteboard_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.SkypeApp_kzf8qxf38zg5c` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.People_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\microsoft.windowscommunicationsapps_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.Advertising.Xaml_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.MixedReality.Portal_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.Office.Word_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.Office.Excel_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.Office.PowerPoint_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.Office.OneNote_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.OutlookPWA_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\MicrosoftTeams_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\MSTeams_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.Windows.DevHome_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.YourPhone_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\MicrosoftWindows.CrossDevice_cw5n1h2txyewy` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.Microsoft3DViewer_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.MicrosoftPowerBIForWindows_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\MicrosoftCorporationII.MailforSurfaceHub_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.MicrosoftTeamsforSurfaceHub_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.Flipgrid_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.WindowsBackup_8wekyb3d8bbwe` | yes | yes | yes |
| App | clear the cache of `*Client.CBS*` | yes | yes | yes |
| App | clear the cache of `*StartMenuExperienceHost*` | yes | yes | yes |
| App | clear the cache of `*TCUI*` | yes | yes | yes |
| Process | stop `OneDrive` | yes | yes | yes |
| Process | stop `OneDriveSetup` | yes | yes | yes |
| Process | stop `OneDriveStandaloneUpdater` | yes | yes | yes |
| App | remove packages matching `*OneDrive*` (family) | yes | yes | yes |
| App | remove packages matching `*Microsoft.SkyDrive*` (family) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\OneDrive` : `DisableFileSyncNGSC` = `1` (REG_DWORD) | yes | yes | yes |
| Command | Delete the OneDrive installer files | yes | yes | yes |

</details>

### Privacy (`14-privacy.yml`, 93 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection` : `AllowTelemetry` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection` : `AllowTelemetry` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\DataCollection` : `MaxTelemetryAllowed` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\AppCompat` : `AITEnable` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\AppCompat` : `DisableInventory` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\AppCompat` : `DisableUAR` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\AdvertisingInfo` : `Enabled` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\AdvertisingInfo` : `DisabledByGroupPolicy` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager` : `SystemPaneSuggestionsEnabled` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager` : `SoftLandingEnabled` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager` : `RotatingLockScreenEnabled` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager` : `RotatingLockScreenOverlayEnabled` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager` : `SubscribedContent-338387Enabled` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager` : `SubscribedContent-353694Enabled` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager` : `SubscribedContent-353696Enabled` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager` : `SubscribedContent-310093Enabled` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\CloudContent` : `DisableWindowsSpotlightFeatures` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\CloudContent` : `DisableConsumerFeatures` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\CloudContent` : `DisableSoftLanding` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\CloudContent` : `DisableCloudOptimizedContent` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager` : `FeatureManagementEnabled` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager` : `OemPreInstalledAppsEnabled` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager` : `PreInstalledAppsEnabled` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager` : `SilentInstalledAppsEnabled` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager` : `SoftLandingEnabled` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\LocationAndSensors` : `DisableLocation` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\LocationAndSensors` : `DisableWindowsLocationProvider` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\LocationAndSensors` : `DisableLocationScripting` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\ConsentStore\location` : `Value` = `Deny` (REG_SZ) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy` : `LetAppsRunInBackground` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy` : `LetAppsAccessCamera` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy` : `LetAppsAccessMicrophone` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy` : `LetAppsAccessNotifications` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy` : `LetAppsAccessAccountInfo` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy` : `LetAppsAccessLocation` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy` : `LetAppsAccessMotion` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy` : `LetAppsAccessRadio` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\AutoLogger-Diagtrack-ConnectedLogger` : `Start` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\AutoLogger-Diagtrack-ListenerLogger` : `Start` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\AutoLogger-Microsoft-Windows-Diagnostics-Channel-Logger` : `Start` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Error Reporting` : `Disabled` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\Windows Error Reporting` : `Disabled` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Siuf\Rules` : `NumberOfSIUFInPeriod` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Siuf\Rules` : `PeriodInNanoSeconds` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection` : `DoNotShowFeedbackNotifications` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager` : `SubscribedContent-338389Enabled` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager` : `SubscribedContent-310093Enabled` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\System` : `EnableActivityFeed` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\System` : `PublishUserActivities` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\System` : `UploadUserActivities` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\System` : `AllowClipboardHistory` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\System` : `AllowCrossDeviceClipboard` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\WindowsInkWorkspace` : `AllowWindowsInkWorkspace` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\HandwritingErrorReports` : `PreventHandwritingErrorReports` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\Software\Microsoft\Input\TIPC` : `Enabled` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\AdvertisingInfo` : `Enabled` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\Device Metadata` : `PreventDeviceMetadataFromNetwork` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search` : `AllowCortana` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search` : `DisableWebSearch` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search` : `ConnectedSearchUseWeb` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search` : `AllowSearchToUseLocation` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search` : `AllowCloudSearch` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search` : `DisableIndexingEncryptedItems` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search` : `PreventCloudSearchContent` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\PolicyManager\default\WiFi\AllowWiFiHotSpotReporting` : `Value` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\PolicyManager\default\WiFi\AllowAutoConnectToWiFiSenseHotspots` : `Value` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WcmSvc\wifinetworkmanager` : `AutoConnectAllowedOEM` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WcmSvc\GroupPolicy` : `fMinimizeConnections` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Biometrics` : `Enabled` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\CloudContent` : `DisableSoftLanding` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection` : `DoNotShowFeedbackNotifications` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\AppCompat` : `AITEnable` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\AppCompat` : `DisableInventory` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\AppCompat` : `DisableUAR` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\AppCompat` : `DisableScriptedEDP` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Search` : `BingSearchEnabled` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Search` : `CortanaConsent` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\InputPersonalization` : `RestrictImplicitTextCollection` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\InputPersonalization` : `RestrictImplicitInkCollection` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\InputPersonalization\TrackedContacts` : `HCFeedbackOnASEnabled` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer` : `NoInternetOpenWith` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer` : `NoOnlineSharing` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsCopilot` : `TurnOffWindowsCopilot` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\Software\Policies\Microsoft\Windows\WindowsCopilot` : `TurnOffWindowsCopilot` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsCopilot` : `DisableAIDataCollection` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\System` : `EnableAIShell` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\System` : `AllowAITelemetry` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection` : `AllowCommercialDataPipeline` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search` : `EnableAIAnalytics` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsBackup` : `DisableWindowsBackup` = `1` (REG_DWORD) | yes | yes | yes |
| Command | Remove the Steps Recorder feature | yes | yes | yes |
| Command | Remove the Media Player package (Windows 10 only) | yes | yes | yes |
| Command | Remove the Windows Media Player feature | yes | yes | yes |

</details>

### Performance basics (`15-performance.yml`, 31 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\PriorityControl` : `Win32PrioritySeparation` = `38` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\BackgroundAccessApplications` : `GlobalUserDisabled` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Search` : `BackgroundAppGlobalToggle` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\Control Panel\Desktop` : `UserPreferencesMask` = `9012038010000000` (REG_BINARY) | yes | yes | yes |
| Registry | `HKCU\Control Panel\Desktop\WindowMetrics` : `MinAnimate` = `0` (REG_SZ) | yes | yes | yes |
| Registry | `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `ListviewShadow` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\Software\Microsoft\Windows\DWM` : `EnableAeroPeek` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\Software\Microsoft\Windows\DWM` : `AlwaysHibernateThumbnails` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\Control Panel\Desktop` : `DragFullWindows` = `0` (REG_SZ) | yes | yes | yes |
| Registry | `HKCU\Control Panel\Desktop` : `FontSmoothing` = `2` (REG_SZ) | yes | yes | yes |
| Registry | `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `TaskbarAnimations` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `IconsOnly` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\Control Panel\Desktop` : `MenuShowDelay` = `0` (REG_SZ) | yes | yes | yes |
| Registry | `HKCU\Control Panel\Desktop` : `LowLevelHooksTimeout` = `1000` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\Control Panel\Desktop` : `WaitToKillAppTimeout` = `2000` (REG_SZ) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control` : `WaitToKillServiceTimeout` = `2000` (REG_SZ) | yes | yes | yes |
| Registry | `HKCU\Control Panel\Desktop` : `HungAppTimeout` = `1000` (REG_SZ) | yes | yes | yes |
| Registry | `HKCU\Control Panel\Desktop` : `AutoEndTasks` = `1` (REG_SZ) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\ContentIndex` : `StartupDelay` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Serialize` : `StartupDelayInMSec` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\Control Panel\Mouse` : `MouseSpeed` = `0` (REG_SZ) | yes | yes | yes |
| Registry | `HKCU\Control Panel\Mouse` : `MouseThreshold1` = `0` (REG_SZ) | yes | yes | yes |
| Registry | `HKCU\Control Panel\Mouse` : `MouseThreshold2` = `0` (REG_SZ) | yes | yes | yes |
| Registry | `HKCU\Control Panel\Mouse` : `DoubleClickSpeed` = `400` (REG_SZ) | yes | yes | yes |
| Registry | `HKCU\Control Panel\Mouse` : `MouseHoverTime` = `10` (REG_SZ) | yes | yes | yes |
| Registry | `HKCU\Control Panel\Keyboard` : `KeyboardDelay` = `0` (REG_SZ) | yes | yes | yes |
| Registry | `HKCU\Control Panel\Keyboard` : `KeyboardSpeed` = `31` (REG_SZ) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\mouclass\Parameters` : `MouseDataQueueSize` = `16` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\kbdclass\Parameters` : `KeyboardDataQueueSize` = `16` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile` : `GPUThrottling` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\Class\{4d36e968-e325-11ce-bfc1-08002be10318}\0000` : `RMHdcpKeyglobZero` = `1` (REG_DWORD) | yes | yes | yes |

</details>

### Store and Xbox (`12-store-xbox.yml`, 56 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Process | stop `WinStore.App` | yes | if Store removed | if Store removed |
| Process | stop `WinStore.App.Host` | yes | if Store removed | if Store removed |
| Process | stop `WSService` | yes | if Store removed | if Store removed |
| Process | stop `InstallAgent` | yes | if Store removed | if Store removed |
| Process | stop `InstallAgentUserSvc` | yes | if Store removed | if Store removed |
| Process | stop `GameBar` | yes | if Store removed | if Store removed |
| Process | stop `GameBarFTServer` | yes | if Store removed | if Store removed |
| Process | stop `XboxGameBarWidgets` | yes | if Store removed | if Store removed |
| Service | `AppXSvc` set to Manual | yes | if Store removed | if Store removed |
| Service | `ClipSVC` set to Manual | yes | if Store removed | if Store removed |
| Service | `InstallService` set to Disabled | yes | if Store removed | if Store removed |
| Service | `WSService` set to Disabled | yes | if Store removed | if Store removed |
| Service | `WalletService` set to Disabled | yes | if Store removed | if Store removed |
| Service | `XblAuthManager` set to Disabled | yes | if Store removed | if Store removed |
| Service | `XblGameSave` set to Disabled | yes | if Store removed | if Store removed |
| Service | `XboxGipSvc` set to Disabled | yes | if Store removed | if Store removed |
| Service | `XboxNetApiSvc` set to Disabled | yes | if Store removed | if Store removed |
| Service | `BcastDVRUserService` set to Disabled | yes | if Store removed | if Store removed |
| Service | `TokenBroker` set to Disabled | yes | if Store removed | if Store removed |
| App | remove packages matching `Microsoft.WindowsStore*` (family) | yes | if Store removed | if Store removed |
| App | remove packages matching `Microsoft.StorePurchaseApp*` (family) | yes | if Store removed | if Store removed |
| App | remove packages matching `Microsoft.StoreExtensions*` (family) | yes | if Store removed | if Store removed |
| App | remove packages matching `Microsoft.XboxIdentityProvider*` (family) | yes | if Store removed | if Store removed |
| App | remove packages matching `Microsoft.Xbox.TCUI*` (family) | yes | if Store removed | if Store removed |
| App | remove packages matching `Microsoft.XboxGameOverlay*` (family) | yes | if Store removed | if Store removed |
| App | remove packages matching `Microsoft.XboxGamingOverlay*` (family) | yes | if Store removed | if Store removed |
| App | remove packages matching `Microsoft.XboxSpeechToTextOverlay*` (family) | yes | if Store removed | if Store removed |
| App | remove packages matching `Microsoft.Xbox*` (family) | yes | if Store removed | if Store removed |
| App | remove packages matching `*Microsoft.GamingApp*` (family) | yes | if Store removed | if Store removed |
| App | remove packages matching `*Microsoft.XboxApp*` (family) | yes | if Store removed | if Store removed |
| Registry | `HKCU\SOFTWARE\Microsoft\GameBar` : `UseNexusForGameBarEnabled` = `0` (REG_DWORD) | yes | if Store removed | if Store removed |
| Registry | `HKCU\SOFTWARE\Microsoft\GameBar` : `AutoGameModeEnabled` = `0` (REG_DWORD) | yes | if Store removed | if Store removed |
| Registry | `HKCU\SOFTWARE\Microsoft\GameBar` : `AutoGameModeDeclaredAllowed` = `0` (REG_DWORD) | yes | if Store removed | if Store removed |
| Registry | `HKCU\SOFTWARE\Microsoft\GameBar` : `ShowStartupPanel` = `0` (REG_DWORD) | yes | if Store removed | if Store removed |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\GameDVR` : `EnableGameDVR` = `0` (REG_DWORD) | yes | if Store removed | if Store removed |
| Registry | `HKCU\System\GameConfigStore` : `GameDVR_AllowGameDVR` = `0` (REG_DWORD) | yes | if Store removed | if Store removed |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\GameDVR` : `AppCaptureEnabled` = `0` (REG_DWORD) | yes | if Store removed | if Store removed |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\GameDVR` : `HistoricalCaptureEnabled` = `0` (REG_DWORD) | yes | if Store removed | if Store removed |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\GameDVR` : `AudioCaptureEnabled` = `0` (REG_DWORD) | yes | if Store removed | if Store removed |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\GameDVR` : `CursorCaptureEnabled` = `0` (REG_DWORD) | yes | if Store removed | if Store removed |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\GameDVR` : `AllowGameDVR` = `0` (REG_DWORD) | yes | if Store removed | if Store removed |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\GameDVR` : `AppCaptureEnabled` = `0` (REG_DWORD) | yes | if Store removed | if Store removed |
| Registry key | delete `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsStore\WindowsUpdate` | yes | if Store removed | if Store removed |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\WindowsStore` : `RemoveWindowsStore` = `1` (REG_DWORD) | yes | if Store removed | if Store removed |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\WindowsStore` : `DisableStoreApps` = `1` (REG_DWORD) | yes | if Store removed | if Store removed |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\WindowsStore` : `AutoDownload` = `2` (REG_DWORD) | yes | if Store removed | if Store removed |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\WindowsStore` : `DisableOSUpgrade` = `1` (REG_DWORD) | yes | if Store removed | if Store removed |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\WindowsStore` : `DisableStoreContextSearch` = `1` (REG_DWORD) | yes | if Store removed | if Store removed |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\WindowsStore` : `AllowStoreToRunInBackground` = `0` (REG_DWORD) | yes | if Store removed | if Store removed |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\WindowsStore` : `EnableAutoStoreUpdates` = `0` (REG_DWORD) | yes | if Store removed | if Store removed |
| Task | delete `\Microsoft\Windows\InstallService\SmartRetry` | yes | if Store removed | if Store removed |
| Task | delete `\Microsoft\Windows\WS\WSRefreshBannedAppsListTask` | yes | if Store removed | if Store removed |
| Task | delete `\Microsoft\Windows\WS\WSTask` | yes | if Store removed | if Store removed |
| Task | delete `\Microsoft\Windows\WCM\WiFiTask` | yes | if Store removed | if Store removed |
| Command | Disable the Xbox game save tasks | yes | if Store removed | if Store removed |
| Command | Delete Store and Xbox program and data folders | yes | if Store removed | if Store removed |

</details>

### Defender (`13-defender.yml`, 55 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Process | stop `NisSrv` | yes | if Defender removed | if Defender removed |
| Process | stop `SecurityHealthHost` | yes | if Defender removed | if Defender removed |
| Process | stop `SecurityHealthService` | yes | if Defender removed | if Defender removed |
| Process | stop `SecurityHealthSystray` | yes | if Defender removed | if Defender removed |
| Process | stop `MsMpEng` | yes | if Defender removed | if Defender removed |
| Process | stop `smartscreen` | yes | if Defender removed | if Defender removed |
| Service | `WinDefend` removed | yes | if Defender removed | if Defender removed |
| Service | `Sense` removed | yes | if Defender removed | if Defender removed |
| Service | `WdNisSvc` removed | yes | if Defender removed | if Defender removed |
| Service | `SecurityHealthService` removed | yes | if Defender removed | if Defender removed |
| Service | `SgrmBroker` removed | yes | if Defender removed | if Defender removed |
| Service | `SgrmAgent` removed | yes | if Defender removed | if Defender removed |
| Service | `MsSecCore` removed | yes | if Defender removed | if Defender removed |
| Service | `webthreatdefusersvc` removed | yes | if Defender removed | if Defender removed |
| Service | `webthreatdefsvc` removed | yes | if Defender removed | if Defender removed |
| Service | `MDCoreSvc` removed | yes | if Defender removed | if Defender removed |
| Service | `WdFilter` removed | yes | if Defender removed | if Defender removed |
| Service | `WdBoot` removed | yes | if Defender removed | if Defender removed |
| Task | delete `\Microsoft\Windows\Windows Defender\Windows Defender Cache Maintenance` | yes | if Defender removed | if Defender removed |
| Task | delete `\Microsoft\Windows\Windows Defender\Windows Defender Cleanup` | yes | if Defender removed | if Defender removed |
| Task | delete `\Microsoft\Windows\Windows Defender\Windows Defender Scheduled Scan` | yes | if Defender removed | if Defender removed |
| Task | delete `\Microsoft\Windows\Windows Defender\Windows Defender Verification` | yes | if Defender removed | if Defender removed |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows Defender` : `DisableAntiSpyware` = `1` (REG_DWORD) | yes | if Defender removed | if Defender removed |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\Real-Time Protection` : `DisableBehaviorMonitoring` = `1` (REG_DWORD) | yes | if Defender removed | if Defender removed |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows Defender\Real-Time Protection` : `DisableScanOnRealtimeEnable` = `1` (REG_DWORD) | yes | if Defender removed | if Defender removed |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Microsoft Antimalware\Real-Time Protection` : `DisableOnAccessProtection` = `1` (REG_DWORD) | yes | if Defender removed | if Defender removed |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Microsoft Antimalware\Real-Time Protection` : `DisableScanOnRealtimeEnable` = `1` (REG_DWORD) | yes | if Defender removed | if Defender removed |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows Defender` : `PUAProtection` = `0` (REG_DWORD) | yes | if Defender removed | if Defender removed |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer` : `SmartScreenEnabled` = `Off` (REG_SZ) | yes | if Defender removed | if Defender removed |
| Registry | `HKLM\Software\Policies\Microsoft\System` : `EnableSmartScreen` = `0` (REG_DWORD) | yes | if Defender removed | if Defender removed |
| Registry | `HKLM\Software\Policies\Microsoft\Windows Defender\SmartScreen` : `EnableSmartScreen` = `0` (REG_DWORD) | yes | if Defender removed | if Defender removed |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\AppHost` : `EnableWebContentEvaluation` = `0` (REG_DWORD) | yes | if Defender removed | if Defender removed |
| Registry | `HKCU\SOFTWARE\Microsoft\Edge` : `SmartScreenEnabled` = `0` (REG_SZ) | yes | if Defender removed | if Defender removed |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\DeviceGuard\Scenarios\HypervisorEnforcedCodeIntegrity` : `Enabled` = `0` (REG_DWORD) | yes | - | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\CI\Config` : `VulnerableDriverBlocklistEnable` = `0` (REG_DWORD) | yes | - | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\CI\Policy` : `VerifiedAndReputablePolicyState` = `0` (REG_DWORD) | yes | if Defender removed | if Defender removed |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\DefenderApiLogger` : `Start` = `0` (REG_DWORD) | yes | if Defender removed | if Defender removed |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\WMI\Autologger\DefenderAuditLogger` : `Start` = `0` (REG_DWORD) | yes | if Defender removed | if Defender removed |
| Registry key | delete `HKLM\SOFTWARE\Classes\*\ShellEx\ContextMenuHandlers\EPP` | yes | if Defender removed | if Defender removed |
| Registry key | delete `HKLM\SOFTWARE\Classes\Drive\ShellEx\ContextMenuHandlers\EPP` | yes | if Defender removed | if Defender removed |
| Registry key | delete `HKLM\SOFTWARE\Classes\Directory\ShellEx\ContextMenuHandlers\EPP` | yes | if Defender removed | if Defender removed |
| Registry | delete value `SecurityHealth` in `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Run` | yes | if Defender removed | if Defender removed |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\WTDS\Components` : `ServiceEnabled` = `0` (REG_DWORD) | yes | if Defender removed | if Defender removed |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows Defender\Spynet` : `SubmitSamplesConsent` = `0` (REG_DWORD) | yes | if Defender removed | if Defender removed |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows Defender\Spynet` : `SpyNetReporting` = `0` (REG_DWORD) | yes | if Defender removed | if Defender removed |
| App | remove packages matching `*SecHealthUI*` (family) | yes | if Defender removed | if Defender removed |
| App | remove packages matching `Microsoft.Windows.Apprep.ChxApp*` (family) | yes | if Defender removed | if Defender removed |
| Command | Disable the Defender definitions feature (DISM) | yes | if Defender removed | if Defender removed |
| Command | Delete Windows Security program files and a Defender network driver | yes | if Defender removed | if Defender removed |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.Windows.SecHealthUI_cw5n1h2txyewy` | yes | if Defender removed | if Defender removed |
| Command | Turn off early-launch anti-malware drivers (boot setting) | yes | - | - |
| Command | Delete Defender driver files | yes | - | - |
| Command | Delete Defender program and data folders | yes | - | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\kernel` : `DisableExceptionChainValidation` = `1` (REG_DWORD) | yes | - | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\kernel` : `DisableControlFlowGuardXfg` = `1` (REG_DWORD) | yes | - | - |

</details>

### Latency stack (`23-tuned.yml`, 76 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Command | Remove the forced platform clock boot setting | yes | yes | - |
| Command | Set data execution prevention to opt-in | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\kernel` : `GlobalTimerResolutionRequests` = `1` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile` : `SystemResponsiveness` = `10` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile` : `NetworkThrottlingIndex` = `4294967295` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile` : `NoLazyMode` = `1` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile` : `LazyModeTimeout` = `0` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games` : `GPU Priority` = `8` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games` : `Priority` = `6` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games` : `Scheduling Category` = `High` (REG_SZ) | yes | yes | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Multimedia\SystemProfile\Tasks\Games` : `SFIO Priority` = `High` (REG_SZ) | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control` : `SvcHostSplitThresholdInKB` = `4294967295` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management` : `DisablePagingExecutive` = `0` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management` : `LargeSystemCache` = `0` (REG_DWORD) | yes | yes | - |
| Registry | delete value `DisablePageCombining` in `HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management` | yes | yes | - |
| Command | Turn on memory page combining | - | yes | - |
| Command | Power plan: minimum processor state 5% | yes | yes | - |
| Command | Power plan: maximum processor state 100% | yes | yes | - |
| Command | Power plan: keep all CPU cores unparked | yes | yes | - |
| Command | Apply the power plan | yes | yes | - |
| Command | Power plan: PCIe link power saving off | yes | yes | - |
| Command | Apply the power plan | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\Power` : `PowerThrottlingOff` = `1` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\Power\PowerThrottling` : `PowerThrottlingOff` = `1` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\Power` : `EnergyEstimationEnabled` = `0` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\Power` : `EventProcessorEnabled` = `0` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\Power` : `MSDisabled` = `1` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\Power` : `ThermalTelemetryVerbosity` = `0` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\Power` : `HiberbootEnabled` = `0` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\Power` : `CsEnabled` = `0` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\Power` : `PlatformAoAcOverride` = `0` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\Power` : `AoAcRemotableEnable` = `0` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\Power` : `AwayModeEnabled` = `0` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\USB` : `SelectiveSuspendEnabled` = `0` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\pci\Parameters` : `ASPMOverride` = `1` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\storahci\Parameters\Device` : `HIPM` = `0` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\storahci\Parameters\Device` : `DIPM` = `0` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\nvme\Parameters\Device` : `EnableAPST` = `0` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\stornvme\Parameters\Device` : `IdlePowerMode` = `0` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\stornvme\Parameters\Device` : `DisableDSTThrottle` = `1` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\Storage` : `StorageD3InModernStandby` = `0` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\spaceport\Parameters` : `IoLatencyCap` = `0` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\rdyboost\Parameters` : `StopPolling` = `1` (REG_DWORD) | yes | yes | - |
| Command | Desktops only: never sleep, never turn off the screen, no lid action | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\GraphicsDrivers` : `TdrDelay` = `10` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\GraphicsDrivers` : `TdrLevel` = `3` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\GraphicsDrivers` : `HwSchMode` = `2` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\fontdrvhost.exe\PerfOptions` : `CpuPriorityClass` = `3` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\ctfmon.exe\PerfOptions` : `CpuPriorityClass` = `3` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\sihost.exe\PerfOptions` : `CpuPriorityClass` = `3` (REG_DWORD) | yes | yes | - |
| Command | Turn off network adapter interrupt moderation | yes | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\DeviceGuard` : `EnableVirtualizationBasedSecurity` = `0` (REG_DWORD) | yes | - | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\DeviceGuard` : `HyperVVirtualizationBasedSecurityOptout` = `1` (REG_DWORD) | yes | - | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\DeviceGuard` : `RequirePlatformSecurityFeatures` = `0` (REG_DWORD) | yes | - | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\DeviceGuard\Scenarios\CredentialGuard` : `Enabled` = `0` (REG_DWORD) | yes | - | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\DeviceGuard\Scenarios\SystemGuard` : `Enabled` = `0` (REG_DWORD) | yes | - | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\DeviceGuard\Scenarios\KernelShadowStacks` : `Enabled` = `0` (REG_DWORD) | yes | - | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\Lsa` : `LsaCfgFlags` = `0` (REG_DWORD) | yes | - | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\DeviceGuard` : `EnableVirtualizationBasedSecurity` = `0` (REG_DWORD) | yes | - | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\DeviceGuard\Scenarios\HypervisorEnforcedCodeIntegrity` : `Enabled` = `0` (REG_DWORD) | yes | - | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\DeviceGuard\Scenarios\CredentialGuard` : `Enabled` = `0` (REG_DWORD) | yes | - | - |
| Service | `CDPSvc` set to Disabled | yes | yes | - |
| Service | `CDPUserSvc` set to Disabled | yes | yes | - |
| Service | `RasMan` set to Disabled | yes | yes | - |
| Service | `SstpSvc` set to Disabled | yes | yes | - |
| Service | `LanmanServer` set to Disabled | yes | yes | - |
| Service | `DusmSvc` set to Disabled | yes | yes | - |
| Service | `Ndu` set to Disabled | yes | yes | - |
| Service | `InventorySvc` set to Disabled | yes | yes | - |
| Service | `whesvc` set to Disabled | yes | yes | - |
| Service | `WSAIFabricSvc` set to Disabled | yes | yes | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\CompatTelRunner.exe` : `Debugger` = `%SystemRoot%\System32\taskkill.exe` (REG_SZ) | yes | yes | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\DeviceCensus.exe` : `Debugger` = `%SystemRoot%\System32\taskkill.exe` (REG_SZ) | yes | yes | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\AggregatorHost.exe` : `Debugger` = `%SystemRoot%\System32\taskkill.exe` (REG_SZ) | yes | yes | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy` : `LetAppsRunInBackground` = `2` (REG_DWORD) | if Search unticked | if Search unticked | - |
| Registry | `HKLM\SOFTWARE\Microsoft\WindowsRuntime\ActivatableClassId\Windows.Gaming.GameBar.PresenceServer.Internal.PresenceWriter` : `ActivationType` = `0` (REG_DWORD) | yes | if Store removed | - |

</details>

### Tiny layer (`20-tiny.yml`, 37 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Command | Turn off the hypervisor at boot | yes | - | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management` : `FeatureSettingsOverride` = `3` (REG_DWORD) | yes | - | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management` : `FeatureSettingsOverrideMask` = `3` (REG_DWORD) | yes | - | - |
| Service | `SysMain` set to Disabled | yes | - | - |
| Command | Turn off hibernation | yes | - | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\Power` : `HibernateEnabledDefault` = `0` (REG_DWORD) | yes | - | - |
| Command | Remove the paging file and crash dumps | yes | - | - |
| Command | Disable the recovery environment | yes | - | - |
| Command | Delete recovery environment files | yes | - | - |
| Command | Turn off automatic recovery at boot | yes | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\SystemRestore` : `DisableSR` = `1` (REG_DWORD) | yes | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\SystemRestore` : `RPSessionInterval` = `0` (REG_DWORD) | yes | - | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows NT\SystemRestore` : `DisableConfig` = `1` (REG_DWORD) | yes | - | - |
| Command | Remove WordPad, IE mode and PowerShell ISE | yes | - | - |
| Command | Clean the component store (DISM) | yes | - | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\DeliveryOptimization` : `DODownloadMode` = `0` (REG_DWORD) | yes | - | - |
| Service | `DoSvc` set to Disabled | yes | - | - |
| Service | `WaaSMedicSvc` set to Disabled | yes | - | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\StorageSense` : `AllowStorageSenseGlobal` = `0` (REG_DWORD) | yes | - | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\Maintenance` : `NoAutomaticMaintenance` = `1` (REG_DWORD) | yes | - | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\mouclass\Parameters` : `MouseDataQueueSize` = `21` (REG_DWORD) | yes | - | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\kbdclass\Parameters` : `KeyboardDataQueueSize` = `21` (REG_DWORD) | yes | - | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\kbdclass\Parameters` : `ThreadPriority` = `31` (REG_DWORD) | yes | - | - |
| Registry | `HKCU\System\GameConfigStore` : `GameDVR_FSEBehaviorMode` = `2` (REG_DWORD) | yes | - | - |
| Registry | `HKCU\System\GameConfigStore` : `GameDVR_HonorUserFSEBehaviorMode` = `1` (REG_DWORD) | yes | - | - |
| Registry | `HKCU\System\GameConfigStore` : `GameDVR_FSEBehavior` = `2` (REG_DWORD) | yes | - | - |
| Registry | `HKCU\System\GameConfigStore` : `GameDVR_DXGIHonorFSEWindowsCompatible` = `1` (REG_DWORD) | yes | - | - |
| Registry | `HKCU\System\GameConfigStore` : `GameDVR_EFSEFeatureFlags` = `0` (REG_DWORD) | yes | - | - |
| Task | delete `\Microsoft\Windows\Defrag\ScheduledDefrag` | yes | - | - |
| Task | delete `\Microsoft\Windows\DiskFootprint\Diagnostics` | yes | - | - |
| Task | delete `\Microsoft\Windows\Autochk\Proxy` | yes | - | - |
| Task | delete `\Microsoft\Windows\Sysmain\HybridDriveCachePrepopulate` | yes | - | - |
| Task | delete `\Microsoft\Windows\Sysmain\ResPriStaticDbSync` | yes | - | - |
| Task | delete `\Microsoft\Windows\Sysmain\WsSwapAssessmentTask` | yes | - | - |
| Task | delete `\Microsoft\Windows\Windows Error Reporting\QueueReporting` | yes | - | - |
| Task | delete `\Microsoft\Windows\Application Experience\PcaPatchDbTask` | yes | - | - |
| Task | delete `\Microsoft\Windows\Application Experience\StartupAppTask` | yes | - | - |

</details>

### Lite layer (`21-light.yml`, 23 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Command | Block the old Help window program | - | yes | - |
| Service | `VSS` set to Disabled | - | yes | - |
| Service | `W32Time` set to Automatic | - | yes | - |
| Service | `defragsvc` set to Manual | - | yes | - |
| Service | `WbioSrvc` set to Manual | - | yes | - |
| Service | `WaaSMedicSvc` set to Manual | - | yes | - |
| Service | `DisplayEnhancementService` set to Manual | - | yes | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\SystemRestore` : `DisableSR` = `1` (REG_DWORD) | - | yes | - |
| Command | Turn off hibernation | - | yes | - |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\GameDVR` : `HistoricalCaptureEnabled` = `0` (REG_DWORD) | - | if Store kept | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU` : `NoAutoUpdate` = `0` (REG_DWORD) | - | yes | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU` : `AUOptions` = `2` (REG_DWORD) | - | yes | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU` : `NoAutoRebootWithLoggedOnUsers` = `1` (REG_DWORD) | - | yes | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU` : `AUPowerManagement` = `0` (REG_DWORD) | - | yes | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate` : `DeferFeatureUpdates` = `1` (REG_DWORD) | - | yes | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate` : `DeferFeatureUpdatesPeriodInDays` = `365` (REG_DWORD) | - | yes | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate` : `DeferQualityUpdates` = `1` (REG_DWORD) | - | yes | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate` : `DeferQualityUpdatesPeriodInDays` = `7` (REG_DWORD) | - | yes | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate` : `BranchReadinessLevel` = `20` (REG_DWORD) | - | yes | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate` : `ExcludeWUDriversInQualityUpdate` = `1` (REG_DWORD) | - | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\CrashControl` : `CrashDumpEnabled` = `7` (REG_DWORD) | - | yes | - |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\CrashControl` : `AutoReboot` = `0` (REG_DWORD) | - | yes | - |
| Command | Show all boot failures | - | yes | - |

</details>

### Standard layer (`22-standard.yml`, 24 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Command | Block the old Help window program | - | - | yes |
| Service | `VSS` set to Manual | - | - | yes |
| Service | `W32Time` set to Automatic | - | - | yes |
| Service | `defragsvc` set to Manual | - | - | yes |
| Service | `WbioSrvc` set to Manual | - | - | yes |
| Service | `WaaSMedicSvc` set to Manual | - | - | yes |
| Service | `DPS` set to Automatic | - | - | yes |
| Service | `wmiApSrv` set to Manual | - | - | yes |
| Service | `EventSystem` set to Manual | - | - | yes |
| Service | `SysMain` set to Automatic | - | - | yes |
| Service | `Themes` set to Automatic | - | - | yes |
| Service | `FontCache` set to Manual | - | - | yes |
| Service | `AppIDSvc` set to Manual | - | - | yes |
| Service | `ShellHWDetection` set to Automatic | - | - | yes |
| Service | `LicenseManager` set to Manual | - | - | yes |
| Service | `VaultSvc` set to Manual | - | - | yes |
| Service | `NVDisplay.ContainerLocalSystem` set to Automatic | - | - | yes |
| Service | `DisplayEnhancementService` set to Manual | - | - | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System` : `EnableLUA` = `1` (REG_DWORD) | - | - | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System` : `ConsentPromptBehaviorAdmin` = `5` (REG_DWORD) | - | - | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System` : `PromptOnSecureDesktop` = `1` (REG_DWORD) | - | - | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\SystemRestore` : `DisableSR` = `0` (REG_DWORD) | - | - | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\CrashControl` : `CrashDumpEnabled` = `7` (REG_DWORD) | - | - | yes |
| Command | Show all boot failures | - | - | yes |

</details>

### Anti-cheat support (`25-anticheat.yml`, 1 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Command | Run Restore-AntiCheat.ps1 | - | if Defender kept | if Defender kept |

</details>

### Optional hardware (`30-toggles.yml`, 40 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Service | `BluetoothUserService` set to Disabled | if Bluetooth unticked | if Bluetooth unticked | - |
| Service | `BthAvctpSvc` set to Disabled | if Bluetooth unticked | if Bluetooth unticked | - |
| Service | `BthEnum` set to Disabled | if Bluetooth unticked | if Bluetooth unticked | - |
| Service | `BthHFEnum` set to Disabled | if Bluetooth unticked | if Bluetooth unticked | - |
| Service | `BthLEEnum` set to Disabled | if Bluetooth unticked | if Bluetooth unticked | - |
| Service | `BthA2dp` set to Disabled | if Bluetooth unticked | if Bluetooth unticked | - |
| Service | `BTHMODEM` set to Disabled | if Bluetooth unticked | if Bluetooth unticked | - |
| Service | `Microsoft_Bluetooth_AvrcpTransport` set to Disabled | if Bluetooth unticked | if Bluetooth unticked | - |
| Service | `Microsoft_Bluetooth_AvctpTransport` set to Disabled | if Bluetooth unticked | if Bluetooth unticked | - |
| Service | `RFCOMM` set to Disabled | if Bluetooth unticked | if Bluetooth unticked | - |
| Service | `bthserv` set to Disabled | if Bluetooth unticked | if Bluetooth unticked | - |
| Service | `BTAGService` set to Disabled | if Bluetooth unticked | if Bluetooth unticked | - |
| Service | `BluetoothAudioSvc` set to Disabled | if Bluetooth unticked | if Bluetooth unticked | - |
| Service | `BthMini` set to Disabled | if Bluetooth unticked | if Bluetooth unticked | - |
| Service | `BthRadUsb` set to Disabled | if Bluetooth unticked | if Bluetooth unticked | - |
| Service | `RmSvc` set to Disabled | if Bluetooth unticked | if Bluetooth unticked | - |
| Service | `DevicesFlowUserSvc` set to Disabled | if Bluetooth unticked | if Bluetooth unticked | - |
| Service | `Spooler` set to Disabled | if Printing unticked | if Printing unticked | - |
| Service | `printworkflowusersvc` set to Disabled | if Printing unticked | if Printing unticked | - |
| Service | `stisvc` set to Disabled | if Printing unticked | if Printing unticked | - |
| Service | `PrintNotify` set to Disabled | if Printing unticked | if Printing unticked | - |
| Service | `usbprint` set to Disabled | if Printing unticked | if Printing unticked | - |
| Service | `PrintScanBrokerService` set to Disabled | if Printing unticked | if Printing unticked | - |
| Service | `PrintDeviceConfigurationService` set to Disabled | if Printing unticked | if Printing unticked | - |
| Service | `LPTEnum` set to Disabled | if Printing unticked | if Printing unticked | - |
| Service | `Parallel` set to Disabled | if Printing unticked | if Printing unticked | - |
| Service | `McpManagementService` set to Disabled | if Printing unticked | if Printing unticked | - |
| Service | `DsmSvc` set to Disabled | if Printing unticked and Bluetooth unticked | if Printing unticked and Bluetooth unticked | - |
| Service | `WSearch` set to Disabled | if Search unticked | if Search unticked | - |
| App | remove packages matching `*Microsoft.BingSearch*` (family) | if Search unticked | if Search unticked | - |
| App | remove packages matching `*Microsoft.Windows.Search*` (family) | if Search unticked | if Search unticked | - |
| App | remove packages matching `*MicrosoftWindows.LKG.Search*` (family) | if Search unticked | if Search unticked | - |
| App | remove packages matching `*Cortana*` (family) | if Search unticked | if Search unticked | - |
| App | remove packages matching `*AI.*` (family) | if Search unticked | if Search unticked | - |
| App | remove packages matching `*AIChat*` (family) | if Search unticked | if Search unticked | - |
| App | remove packages matching `*CortanaUI*` (app) | if Search unticked | if Search unticked | - |
| App | remove packages matching `*MiniSearchUI*` (app) | if Search unticked | if Search unticked | - |
| App | remove packages matching `*FESearchUI*` (app) | if Search unticked | if Search unticked | - |
| App | clear the cache of `*Windows.Search*` | if Search unticked | if Search unticked | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\SearchHost.exe` : `Debugger` = `%SystemRoot%\System32\taskkill.exe` (REG_SZ) (Windows 11 only) | if Search unticked | if Search unticked | - |

</details>

### Interface (`16-ui.yml`, 51 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Search` : `SearchboxTaskbarMode` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `ShowTaskViewButton` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `ShowCopilotButton` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `TaskbarMn` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `TaskbarDa` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `TaskbarSmallIcons` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `TaskbarSi` = `2` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `TaskbarGlomLevel` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `MMTaskbarGlomLevel` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `ShowSyncProviderNotifications` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `Start_TrackProgs` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\Software\Policies\Microsoft\Windows\Explorer` : `HidePeopleBar` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer` : `HideSCAMeetNow` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer` : `HideSCAMeetNow` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Chat` : `ChatIcon` = `3` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Feeds` : `EnableFeeds` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Feeds` : `ShellFeedsTaskbarViewMode` = `2` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Dsh` : `AllowNewsAndInterests` = `0` (REG_DWORD) | yes | yes | yes |
| Command | Clear taskbar pins, jump lists and recent items | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer` : `ShowFrequent` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer` : `EnableAutoTray` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `EnableBalloonTips` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `DisallowShaking` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer` : `ShowRunAsDifferentUserInStart` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `LaunchTO` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `HideMergeConflicts` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer` : `ShowCloudIconInNavigationPane` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `NavPaneShowAllFolders` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\CabinetState` : `FullPath` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\CabinetState` : `FullPathAddress` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer` : `Max Cached Icons` = `4096` (REG_SZ) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\PushNotifications` : `ToastEnabled` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\CurrentVersion\PushNotifications` : `NoCloudApplicationNotification` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Notifications\Settings` : `NOC_GLOBAL_SETTING_ALLOW_NOTIFICATION_SOUND` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Notifications\Settings` : `NOC_GLOBAL_SETTING_ALLOW_CRITICAL_TOASTS_ABOVE_LOCK` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Notifications\Settings` : `NOC_GLOBAL_SETTING_ALLOW_TOASTS_ABOVE_LOCK` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Themes\Personalize` : `AppsUseLightTheme` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Themes\Personalize` : `SystemUsesLightTheme` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Themes\Personalize` : `TransparencyEffects` = `0` (REG_DWORD) | yes | yes | yes |
| Registry key | create `HKCU\Software\Classes\CLSID\{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}\InprocServer32` | yes | yes | yes |
| Registry | `HKCU\Software\Classes\CLSID\{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}\InprocServer32` : `(Default)` = (empty) (REG_SZ) | yes | yes | yes |
| Registry | `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\HideDesktopIcons\NewStartPanel` : `{645FF040-5081-101B-9F08-00AA002F954E}` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `Hidden` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `HideFileExt` = `0` (REG_DWORD) | yes | yes | yes |
| Process | stop `explorer` | yes | yes | yes |
| Command | Restart Explorer | yes | yes | yes |
| Command | Remove some Start menu folders | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `IsBatteryPercentageEnabled` = `1` (REG_DWORD) | yes | yes | yes |
| Command | Show battery percentage for every user | yes | yes | yes |
| Command | Delete Terminal shortcuts | yes | yes | yes |
| Command | Keep a Windows PowerShell shortcut | yes | yes | yes |

</details>

### Edge removal (`17-edge.yml`, 63 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Process | stop `msedge` | yes | yes | yes |
| Process | stop `msedgewebview2` | yes | yes | yes |
| Process | stop `MicrosoftEdge*` | yes | yes | yes |
| Process | stop `MicrosoftEdgeUpdate` | yes | yes | yes |
| Process | stop `MicrosoftEdgeElevationService` | yes | yes | yes |
| Process | stop `edge_core` | yes | yes | yes |
| Process | stop `msedgeupdater` | yes | yes | yes |
| Process | stop `MicrosoftEdgeUpdateCom` | yes | yes | yes |
| Service | `edgeupdate` removed | yes | yes | yes |
| Service | `edgeupdatem` removed | yes | yes | yes |
| Service | `MicrosoftEdgeElevationService` removed | yes | yes | yes |
| Service | `MicrosoftEdgeUpdateService` removed | yes | yes | yes |
| Command | Run the Edge updater uninstall | yes | yes | yes |
| App | remove packages matching `Microsoft.MicrosoftEdge.Stable*` (family) | yes | yes | yes |
| App | remove packages matching `Microsoft.MicrosoftEdgeDevToolsClient*` (family) | yes | yes | yes |
| App | remove packages matching `Microsoft.Edge*` (family) | yes | yes | yes |
| App | remove packages matching `MicrosoftEdge*` (family) | yes | yes | yes |
| App | remove packages matching `Microsoft.MicrosoftEdge.Beta*` (family) | yes | yes | yes |
| App | remove packages matching `Microsoft.MicrosoftEdge.Canary*` (family) | yes | yes | yes |
| App | remove packages matching `Microsoft.MicrosoftEdgeDev*` (family) | yes | yes | yes |
| Command | Delete Edge files, shortcuts and folders | yes | yes | yes |
| Command | Take ownership and delete remaining Edge folders | yes | yes | yes |
| Task | delete `\Microsoft\EdgeUpdate\MicrosoftEdgeUpdateTaskMachineCore` | yes | yes | yes |
| Task | delete `\Microsoft\EdgeUpdate\MicrosoftEdgeUpdateTaskMachineUA` | yes | yes | yes |
| Command | Remove Edge update tasks | yes | yes | yes |
| Registry key | delete `HKLM\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\Microsoft Edge` | yes | yes | yes |
| Registry key | delete `HKLM\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\Microsoft Edge Update` | yes | yes | yes |
| Registry key | delete `HKLM\SOFTWARE\Microsoft\Edge` | yes | yes | yes |
| Registry key | delete `HKLM\SOFTWARE\WOW6432Node\Microsoft\Edge` | yes | yes | yes |
| Registry key | delete `HKCR\MSEdgePDF` | yes | yes | yes |
| Registry key | delete `HKCR\MSEdgeMHT` | yes | yes | yes |
| Registry key | delete `HKLM\SOFTWARE\Clients\StartMenuInternet\Microsoft Edge` | yes | yes | yes |
| Registry | delete value `Microsoft Edge` in `HKLM\SOFTWARE\RegisteredApplications` | yes | yes | yes |
| Registry key | delete `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\App Paths\msedge.exe` | yes | yes | yes |
| Registry key | delete `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\msedge.exe` | yes | yes | yes |
| Registry key | delete `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\msedgewebview2.exe` | yes | yes | yes |
| Registry | `HKLM\Software\Policies\Microsoft\EdgeUpdate` : `InstallDefault` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\Software\Policies\Microsoft\EdgeUpdate` : `UpdateDefault` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\Software\Policies\Microsoft\EdgeUpdate` : `CreateDesktopShortcutDefault` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\EdgeUpdate` : `DoNotUpdateToEdgeWithChromium` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | delete value `NoRemove` in `HKLM\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\Microsoft Edge` | yes | yes | yes |
| Registry | delete value `NoModify` in `HKLM\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\Microsoft Edge` | yes | yes | yes |
| Registry | delete value `NoRepair` in `HKLM\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\Microsoft Edge` | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\EdgeUpdateDev` : `AllowUninstall` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | delete value `AppExecutionAlias` in `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced\AppExecutionAlias\msedge` | yes | yes | yes |
| Registry | delete value `AppExecutionAlias` in `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced\AppExecutionAlias\msedgebeta` | yes | yes | yes |
| Registry | delete value `AppExecutionAlias` in `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced\AppExecutionAlias\msedgecanary` | yes | yes | yes |
| Registry | delete value `AppExecutionAlias` in `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced\AppExecutionAlias\msedgewebview` | yes | yes | yes |
| Command | Delete Edge update tasks | yes | yes | yes |
| Command | Remove remaining Edge tasks | yes | yes | yes |
| Registry key | delete `HKLM\SOFTWARE\Classes\microsoft-edge` | yes | yes | yes |
| Registry key | delete `HKLM\SOFTWARE\Classes\MSEdgeHTM` | yes | yes | yes |
| Registry key | delete `HKCR\microsoft-edge` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.MicrosoftEdgeDevToolsClient_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.MicrosoftEdge.Stable_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.MicrosoftEdge.Beta_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.MicrosoftEdge.Canary_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.MicrosoftEdge.Dev_8wekyb3d8bbwe` | yes | yes | yes |
| Registry key | create `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Appx\AppxAllUserStore\Deprovisioned\Microsoft.MicrosoftEdgeDevToolsClient_8wekyb3d8bbwe` | yes | yes | yes |
| Command | Create a placeholder Edge file that blocks re-registration | yes | yes | yes |
| Command | Delete Edge task files | yes | yes | yes |
| Command | Deny access to Edge folders so they are not recreated | yes | yes | yes |
| Command | Add Edge, delivery and telemetry hosts to the hosts file | yes | yes | yes |

</details>

### Windows Update removal (`18-updates.yml`, 42 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU` : `NoAutoUpdate` = `1` (REG_DWORD) | yes | - | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU` : `UseWUServer` = `1` (REG_DWORD) | yes | - | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate` : `WUServer` = `http://127.0.0.1` (REG_SZ) | yes | - | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate` : `WUStatusServer` = `http://127.0.0.1` (REG_SZ) | yes | - | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate` : `UpdateServiceUrlAlternate` = `http://127.0.0.1` (REG_SZ) | yes | - | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate` : `DoNotConnectToWindowsUpdateInternetLocations` = `1` (REG_DWORD) | yes | - | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate` : `DisableWindowsUpdateAccess` = `1` (REG_DWORD) | yes | - | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate` : `SetDisableUXWUAccess` = `1` (REG_DWORD) | yes | - | - |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate` : `ExcludeWUDriversInQualityUpdate` = `1` (REG_DWORD) | yes | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\DriverSearching` : `SearchOrderConfig` = `0` (REG_DWORD) | yes | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\Explorer` : `SettingsPageVisibility` = `hide:windowsupdate` (REG_SZ) | yes | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsUpdate\Auto Update` : `AUOptions` = `1` (REG_DWORD) | yes | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsUpdate\Auto Update` : `NoAutoUpdate` = `1` (REG_DWORD) | yes | - | - |
| Service | `wuauserv` set to Disabled | yes | - | - |
| Service | `UsoSvc` set to Disabled | yes | - | - |
| Service | `WaaSMedicSvc` set to Disabled | yes | - | - |
| Service | `uhssvc` set to Disabled | yes | - | - |
| Service | `sedsvc` set to Disabled | yes | - | - |
| Service | `wuauserv` removed | yes | - | - |
| Service | `UsoSvc` removed | yes | - | - |
| Service | `WaaSMedicSvc` removed | yes | - | - |
| Service | `uhssvc` removed | yes | - | - |
| Service | `sedsvc` removed | yes | - | - |
| Service | `BITS` set to Manual | yes | - | - |
| Task | deleteFolder `\Microsoft\Windows\WindowsUpdate` | yes | - | - |
| Task | deleteFolder `\Microsoft\Windows\UpdateOrchestrator` | yes | - | - |
| Task | deleteFolder `\Microsoft\Windows\WaaSMedic` | yes | - | - |
| Task | deleteFolder `\Microsoft\Windows\rempl` | yes | - | - |
| Command | Delete protected update tasks and the update health tools | yes | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\UsoClient.exe` : `Debugger` = `%SystemRoot%\System32\taskkill.exe` (REG_SZ) | yes | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\MoUsoCoreWorker.exe` : `Debugger` = `%SystemRoot%\System32\taskkill.exe` (REG_SZ) | yes | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\usocoreworker.exe` : `Debugger` = `%SystemRoot%\System32\taskkill.exe` (REG_SZ) | yes | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\wuauclt.exe` : `Debugger` = `%SystemRoot%\System32\taskkill.exe` (REG_SZ) | yes | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\WaaSMedicAgent.exe` : `Debugger` = `%SystemRoot%\System32\taskkill.exe` (REG_SZ) | yes | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\SIHClient.exe` : `Debugger` = `%SystemRoot%\System32\taskkill.exe` (REG_SZ) | yes | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\upfc.exe` : `Debugger` = `%SystemRoot%\System32\taskkill.exe` (REG_SZ) | yes | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\MusNotification.exe` : `Debugger` = `%SystemRoot%\System32\taskkill.exe` (REG_SZ) | yes | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\MusNotificationUx.exe` : `Debugger` = `%SystemRoot%\System32\taskkill.exe` (REG_SZ) | yes | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\MusNotifyIcon.exe` : `Debugger` = `%SystemRoot%\System32\taskkill.exe` (REG_SZ) | yes | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\MoNotificationUx.exe` : `Debugger` = `%SystemRoot%\System32\taskkill.exe` (REG_SZ) | yes | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\Windows10UpgraderApp.exe` : `Debugger` = `%SystemRoot%\System32\taskkill.exe` (REG_SZ) | yes | - | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\UpdateAssistant.exe` : `Debugger` = `%SystemRoot%\System32\taskkill.exe` (REG_SZ) | yes | - | - |

</details>

### Wallpaper (`19-wallpaper.yml`, 10 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Command | Reset permissions of the default theme | yes | yes | yes |
| Command | Run WALLPAPER-APPLY.ps1 | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Policies\Microsoft\Windows\CloudContent` : `DisableSpotlightCollectionOnDesktop` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager` : `RotatingLockScreenEnabled` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager` : `RotatingLockScreenOverlayEnabled` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager` : `SubscribedContent-338387Enabled` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager` : `SubscribedContent-353694Enabled` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager` : `SubscribedContent-353696Enabled` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager` : `SubscribedContent-310093Enabled` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\ContentDeliveryManager` : `SystemPaneSuggestionsEnabled` = `0` (REG_DWORD) | yes | yes | yes |

</details>

### Component trim (`24-shrink.yml`, 1 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Command | Delete stored copies of removed apps and update backups | yes | - | - |

</details>

### Network and system (`40-networking.yml`, 95 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters` : `Tcp1323Opts` = `3` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters` : `DefaultTTL` = `128` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters` : `TcpMaxDupAcks` = `2` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters` : `SackOpts` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters` : `TcpTimedWaitDelay` = `30` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters` : `MaxUserPort` = `65534` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters` : `TcpNumConnections` = `16777214` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters` : `EnablePMTUDiscovery` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters` : `EnablePMTUBHDetect` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters` : `EnableDca` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters` : `EnableTCPA` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters` : `EnableWsd` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters` : `MaxFreeTcbs` = `65536` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters` : `MaxHashTableSize` = `65536` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters` : `GlobalMaxTcpWindowSize` = `65535` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters` : `SynAttackProtect` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters` : `EnableICMPRedirects` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters` : `EnableDeadGWDetect` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters` : `KeepAliveTime` = `300000` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters` : `PerformRouterDiscovery` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters` : `EnableMulticastForwarding` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters` : `EnableForcedIgmpRegistration` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\NetBT\Parameters` : `NodeType` = `2` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows NT\DNSClient` : `EnableMulticast` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\LanmanServer\Parameters` : `IRPStackSize` = `32` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\LanmanServer\Parameters` : `SizReqBuf` = `16384` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\LanmanServer\Parameters` : `Size` = `3` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\LanmanServer\Parameters` : `EnableOplocks` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\LanmanWorkstation\Parameters` : `DisableBandwidthThrottling` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\LanmanWorkstation\Parameters` : `DisableLargeMtu` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\mrxsmb\Parameters` : `DisableBandwidthThrottling` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\mrxsmb10\Parameters` : `DisableBandwidthThrottling` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\afdx\Parameters` : `*RSSQueueCount` = `4` (REG_DWORD) | yes | yes | yes |
| Command | TCP: chimney offload off | yes | yes | yes |
| Command | TCP: direct cache access on | yes | yes | yes |
| Command | TCP: NetDMA on | yes | yes | yes |
| Command | TCP: timestamps off | yes | yes | yes |
| Command | TCP: receive side scaling on | yes | yes | yes |
| Command | Turn off adapter power saving and coalescing features | yes | yes | yes |
| Command | TCP: non-SACK round trip resiliency off | yes | yes | yes |
| Command | TCP: two SYN retransmissions | yes | yes | yes |
| Command | TCP: CTCP congestion control (Internet) | yes | yes | yes |
| Command | TCP: CTCP congestion control (custom) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\LanmanServer\Parameters` : `DisableSMB1` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\LanmanServer\Parameters` : `DisableSMBPerf` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\LanmanServer\Parameters` : `EnableStrictVerify` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\LanmanServer\Parameters` : `AutoShareServer` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\LanmanServer\Parameters` : `AutoShareWks` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control` : `WaitToKillServiceTimeout` = `2000` (REG_SZ) | yes | yes | yes |
| Registry | `HKCU\Control Panel\Desktop` : `WaitToKillAppTimeout` = `2000` (REG_SZ) | yes | yes | yes |
| Registry | `HKCU\Control Panel\Desktop` : `HungAppTimeout` = `1000` (REG_SZ) | yes | yes | yes |
| Registry | `HKCU\Control Panel\Desktop` : `AutoEndTasks` = `1` (REG_SZ) | yes | yes | yes |
| Registry | `HKCU\Control Panel\Desktop` : `MenuShowDelay` = `0` (REG_SZ) | yes | yes | yes |
| Registry | `HKCU\Control Panel\Desktop` : `LowLevelHooksTimeout` = `1000` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Control\ContentIndex` : `StartupDelay` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Serialize` : `StartupDelayInMSec` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System` : `DisableStatusMessages` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System` : `VerboseStatus` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\PersonalizationCSP` : `DesktopImagePath` = (empty) (REG_SZ) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Winlogon` : `EnableQuickReboot` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Winlogon` : `PowerdownAfterShutdown` = `1` (REG_SZ) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System` : `ShutdownWithoutLogon` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `HideFileExt` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `Hidden` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `LaunchTO` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `ShowTaskViewButton` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `ShowCopilotButton` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `TaskbarMn` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `TaskbarDa` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `ShowSyncProviderNotifications` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `Start_TrackProgs` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `ListviewShadow` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `TaskbarAnimations` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `IconsOnly` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `EnableBalloonTips` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `DisallowShaking` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer` : `ShowFrequent` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer` : `EnableAutoTray` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer` : `ShowRunAsDifferentUserInStart` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `HideMergeConflicts` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer` : `ShowCloudIconInNavigationPane` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `NavPaneShowAllFolders` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\CabinetState` : `FullPath` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\CabinetState` : `FullPathAddress` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\PushNotifications` : `ToastEnabled` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Policies\Microsoft\Windows\CurrentVersion\PushNotifications` : `NoCloudApplicationNotification` = `1` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Notifications\Settings` : `NOC_GLOBAL_SETTING_ALLOW_NOTIFICATION_SOUND` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Notifications\Settings` : `NOC_GLOBAL_SETTING_ALLOW_CRITICAL_TOASTS_ABOVE_LOCK` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Notifications\Settings` : `NOC_GLOBAL_SETTING_ALLOW_TOASTS_ABOVE_LOCK` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced` : `ShowSyncProviderNotifications` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Themes\Personalize` : `AppsUseLightTheme` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Themes\Personalize` : `SystemUsesLightTheme` = `0` (REG_DWORD) | yes | yes | yes |
| Registry | `HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Themes\Personalize` : `TransparencyEffects` = `0` (REG_DWORD) | yes | yes | yes |
| Registry key | create `HKCU\Software\Classes\CLSID\{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}\InprocServer32` | yes | yes | yes |
| Registry | `HKCU\Software\Classes\CLSID\{86ca1aa0-34aa-4e8b-a509-50c905bae2a2}\InprocServer32` : `(Default)` = (empty) (REG_SZ) | yes | yes | yes |

</details>

### Gaming buffers (`41-gaming.yml`, 4 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\AFD\Parameters` : `DefaultReceiveWindow` = `16384` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\AFD\Parameters` : `DefaultSendWindow` = `16384` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\AFD\Parameters` : `FastCopyReceiveThreshold` = `1024` (REG_DWORD) | yes | yes | yes |
| Registry | `HKLM\SYSTEM\CurrentControlSet\Services\AFD\Parameters` : `FastSendDatagramThreshold` = `1024` (REG_DWORD) | yes | yes | yes |

</details>

### Timer (`42-timer.yml`, 7 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Command | Create C:\Windows\Atom | yes | yes | - |
| Command | Copy SetTimerResolution.exe | yes | yes | - |
| Registry | `HKLM\SOFTWARE\Project Atom\TimerResolution` : `Enabled` = `1` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SOFTWARE\Project Atom\TimerResolution` : `RequestedUnits` = `5000` (REG_DWORD) | yes | yes | - |
| Registry | `HKLM\SOFTWARE\Project Atom\TimerResolution` : `RequestedMilliseconds` = `0.5` (REG_SZ) | yes | yes | - |
| Registry | `HKLM\SOFTWARE\Project Atom\TimerResolution` : `Mechanism` = `SetTimerResolution.exe --resolution 5000 --no-console (SYSTEM logon task)` (REG_SZ) | yes | yes | - |
| Command | Register and start the 0.5 ms timer task with a CPU safety check | yes | yes | - |

</details>

### Browser (`50-browser.yml`, 6 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Command | Install Brave | if Brave chosen | if Brave chosen | if Brave chosen |
| Command | Install Firefox | if Firefox chosen | if Firefox chosen | if Firefox chosen |
| Command | Install Chrome | if Chrome chosen | if Chrome chosen | if Chrome chosen |
| Registry | `HKLM\SOFTWARE\Project Atom` : `Browser` = `brave` (REG_SZ) | if Brave chosen | if Brave chosen | if Brave chosen |
| Registry | `HKLM\SOFTWARE\Project Atom` : `Browser` = `firefox` (REG_SZ) | if Firefox chosen | if Firefox chosen | if Firefox chosen |
| Registry | `HKLM\SOFTWARE\Project Atom` : `Browser` = `chrome` (REG_SZ) | if Chrome chosen | if Chrome chosen | if Chrome chosen |

</details>

### Toolkit (`60-postinstall.yml`, 1 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Command | Copy the toolkit to the Desktop | yes | yes | yes |

</details>

### Compression (`72-compact.yml`, 5 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Command | Compress Windows system files (CompactOS) | yes | yes | - |
| Command | LZX compress the Windows folder | yes | - | - |
| Command | LZX compress Program Files | yes | - | - |
| Command | LZX compress Program Files (x86) | yes | - | - |
| Command | LZX compress ProgramData | yes | - | - |

</details>

### Final stage (`70-final.yml`, 42 actions)

<details>
<summary>Show actions</summary>

| Type | Action | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| Command | Clean and reset the component store (DISM) | yes | yes | - |
| Command | Run CLEANUP.ps1 | yes | yes | yes |
| Command | Run CLEANUP.ps1 with the full cleanup switches | yes | - | - |
| Service | `wuauserv` set to Manual | - | - | yes |
| Service | `BITS` set to Manual | - | - | yes |
| Service | `CryptSvc` set to Automatic | - | - | yes |
| Service | `msiserver` set to Manual | - | - | yes |
| Service | `UsoSvc` set to Automatic | - | - | yes |
| Service | `WaaSMedicSvc` set to Manual | - | - | yes |
| Service | `TrustedInstaller` set to Manual | - | - | yes |
| Service | `AppXSvc` set to Manual | - | - | yes |
| Service | `ClipSVC` set to Manual | - | - | yes |
| Service | `StateRepository` set to Automatic | - | - | yes |
| Service | `TokenBroker` set to Manual | - | - | yes |
| Service | `InstallService` set to Manual | - | - | yes |
| Registry | delete value `NoAutoUpdate` in `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU` | - | - | yes |
| Registry | delete value `AUOptions` in `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU` | - | - | yes |
| Registry | delete value `DisableWindowsUpdateAccess` in `HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate` | - | - | yes |
| Command | Enable update scan tasks | - | - | yes |
| Command | Reset Windows Update folders and restart its services | - | - | yes |
| Command | Delete temporary files, prefetch, logs and dumps | yes | yes | yes |
| Command | Disable diagnostic and customer experience tasks | yes | yes | yes |
| Command | Disable update tasks | yes | - | - |
| Command | Disable tasks in telemetry, error reporting and similar folders | yes | yes | yes |
| Command | Disable the Xbox game save tasks | yes | yes | yes |
| Command | Disable all Windows Update tasks | yes | - | - |
| Command | Opt out of .NET telemetry | yes | yes | yes |
| Command | Opt out of PowerShell telemetry | yes | yes | yes |
| Command | Refresh group policy | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\WindowsUpdate\Orchestrator\UScheduler_Oobe` : `BlockedOobeUpdaters` = `["MS_Outlook","MS_Copilot","MS_CopilotUpdate","MS_WindowsCopilot","MS_WindowsAIX","MS_WindowsPhoton","MS_DevHome"]` (REG_SZ) | yes | yes | - |
| Command | Delete the app update scheduler task | yes | yes | - |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\OEMInformation` : `Manufacturer` = `Project Atom` (REG_SZ) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\OEMInformation` : `Model` = (empty) (REG_SZ) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\OEMInformation` : `SupportURL` = (empty) (REG_SZ) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion` : `RegisteredOwner` = `Project Atom` (REG_SZ) | yes | yes | yes |
| Registry | `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion` : `RegisteredOrganization` = (empty) (REG_SZ) | yes | yes | yes |
| Command | Rename drive C: to Project Atom | yes | yes | yes |
| Command | Re-register winget if missing | yes | yes | yes |
| Command | Delete broken, Terminal and Edge shortcuts | yes | yes | yes |
| Service | `SysMain` set to Disabled | yes | - | - |
| Command | Write C:\AtomOS-Report.txt | yes | yes | yes |
| Command | Restart Explorer | yes | yes | yes |

</details>

