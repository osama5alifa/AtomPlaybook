# Atom Playbook: post-install toolkit

Applies to version `0.1.2`.

## 1. How the toolkit is used

`60-postinstall` copies the `PostInstall` folder to the Desktop. An existing folder is merged, not replaced.

The playbook uses one file from it: the timer program (Tiny, Lite). Everything else waits for you. Nothing in it runs by itself.

`ADVANCED` at the end of a name means that the item can break Windows, lock you out or lower your security. Most tweaks have a revert with the same name in `7 Reverts & Fixes`. Read a script before you run it, and make a restore point first. `Read Me.txt` in the folder has the same rules.

The file names were checked on 2026-12-22. The scripts were read, not run. The effects of third-party programs are **not verified**.

## 2. Folders

| Folder | Contents | Files |
| --- | --- | --- |
| `0 Start` | Restore point, elevation prompts, temporary files, reserved storage, hibernation, paging file, shortcuts to Windows settings | 18 |
| `1 Privacy` | Telemetry, Cortana and search, location and speech, sync and accounts, apps and Store | 91 |
| `2 System` | Services, background services, performance, Defender, firewall, virtualization-based security | 72 |
| `3 Visuals` | Taskbar and Start, animations, mouse and keyboard, notifications, input latency | 92 |
| `4 Hardware` | CPU, graphics cards (AMD, Intel, Nvidia), memory, network, storage | 244 |
| `5 Advanced` | Boot settings, power plans, timer resolution, browsers, services and debloat, Windows Update | 153 |
| `6 Tools` | Third-party programs (§4) | 21 |
| `7 Reverts & Fixes` | One revert per tweak, fixes, and on and off switches (§3) | 505 |

## 3. `7 Reverts & Fixes`

| Item | What it does |
| --- | --- |
| `Privacy`, `System`, `Visuals`, `Hardware`, `Advanced`, `Start` | Reverts, in the same folders as the tweaks |
| `System\Services\Restore Service Start Types from Backup.bat` | Puts every service and driver back to the start type in the oldest backup that the playbook made |
| `Fixes` | Network icon, Wi-Fi, clipboard, location, phone, printer, webcam, NVIDIA Control Panel, Hyper-V, disk errors, Valorant |
| `ToolBox` | On and off switches, for example Bluetooth, printing, notifications, VPN, Store, search indexing, System Restore |

What to use after the playbook: [01 §7.2](../01_PRODUCT.md#72-revert-scripts).

## 4. `6 Tools`

| File | Tool |
| --- | --- |
| `00 7-Zip.exe` | 7-Zip installer |
| `01 WinUtil.lnk` | Shortcut that downloads a script from the internet and runs it as administrator |
| `02 Winaero Tweaker.exe` | Winaero Tweaker |
| `03 OOSU10.exe` | O&O ShutUp10 |
| `04 WPD.exe` | WPD |
| `05 DeviceCleanup.exe` | Device Cleanup |
| `06 MSI Utility V3 ADVANCED.exe` | MSI Utility |
| `07 ParkControl Setup.exe`, `08 Process Lasso Setup.exe` | ParkControl and Process Lasso installers |
| `09 Lightshot Setup.exe` | Lightshot installer |
| `10 AltTabTer Setup.exe` | Alt-Tab Terminator installer |
| `11 iView PhotoViewer Setup.exe` | Photo viewer installer |
| `12 UnparkCpu.exe` | Unpark CPU |
| `13 PowerSettings Explorer.exe` | Power Settings Explorer |
| `14 StartAllBack.url` | Link to the StartAllBack website |
| `15 Autoruns.exe` | Autoruns |
| `16 Brave Setup.exe` | Brave installer |
| `17 RawAccel.zip` | Raw Accel |
| `Remove Edge` | Three programs that remove Edge, one of them also WebView2 |

## 5. Read before use

| Item | Why |
| --- | --- |
| `6 Tools\01 WinUtil.lnk` | Downloads a script from the internet and runs it as administrator. What it does is decided by its author on that day |
| AMD graphics tweaks | Not all of them have a revert. Reinstalling the graphics driver undoes them |
| `0 Start\6 AutoDeleteTemp.bat` | Also deletes the Windows logs and the folders of an unfinished upgrade |
| `5 Advanced\Power Plans` | Plans of other people that keep the processor at a high speed. The PC gets warmer and a laptop battery empties faster (§6) |
| `5 Advanced\Boot` | Boot settings such as hypervisor off, which anti-cheat games may need |
| `5 Advanced\CPU and App Protection Off` | Turns off protections of the processor and of programs |
| `1 Privacy\Telemetry\Disable App Launch Tracking and Ads.reg` | Also turns fingerprint sign-in off |

No file in the toolkit turns off the heat protection of a graphics card or processor. `5 Advanced\CPU\Disable BD PROCHOT ADVANCED.bat` changes nothing; it explains why that protection stays on.

## 6. Power plans by other makers

20 plans in `5 Advanced\Power Plans`. The names come from the text inside each file. **No licence was found for any of them.** The makers did not confirm that the plans may be shared.

| File | Maker named in the file | Name of the plan |
| --- | --- | --- |
| `adamx.pow` | Adamx | Adamx Tweaking Utility Power Plan |
| `ancel.pow` | Ancel | Ancels Power Plan |
| `atlas.pow` | Atlas | Atlas Power Plan |
| `bitsum.pow` | Bitsum | Bitsum Highest Performance |
| `calypto.pow` | Calypto | Calypto's Low Latency |
| `core.pow` | CoreVeeAir | CoreVeeAir's |
| `exmfree.pow` | EXMTWEAKS | EXM Free Power Plan V6 |
| `FrameSyncBoost.pow` | FrameSyncLabs | FRAMESYNC Labs Boost |
| `hybred.pow` | Hybred | Hybred Low Latency (HP) |
| `kaisen.pow` | none, only the file name | not readable |
| `khorvie.pow` | Khorvie | Khorvie's PowerPlan |
| `kirby.pow` | Kirby | Kirby PowerPlan v1.2 |
| `kizzimo.pow` | Kizzimo | Kizzimo's Extreme Low Latency |
| `lawliet.pow` | Lawliet, Tweak Zone | Lawliet's power plan |
| `nexus.pow` | Nexus LiteOS | Nexus LiteOS Powerplan |
| `powerx.pow` | PowerX | PowerX v2 |
| `sapphire.pow` | SapphireOS | Sapphire |
| `vtrl.pow` | VTRL Optimizer | VTRL Optimized |
| `xilly.pow` | Xilly | Xilly's Public PowerPlan |
| `xos.pow` | imribiy, XOS | imribiy Power Plan |
