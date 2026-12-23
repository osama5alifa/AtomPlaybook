# Atom Playbook 0.1.2: audit report

Date: 2026-12-22. Scope: the source of `0.1.2`, compared with `0.1.1`. Sections 1 to 6 are the first pass, section 7 is the second pass over every option, step and failure. Numbers are from the final source.

Nothing here ran on a live Windows. The words in the evidence column mean:

| Word | Meaning |
|---|---|
| unit tested | A small script ran the code on made-up files or scratch registry keys |
| static check | A script or a read-only query of Windows checked it |
| code read only | Read and followed by hand |
| documented | The linked page says so |

## 1. The PowerShell bug

AME Wizard starts an inline step as `powershell -C "<command>"` and escapes nothing. A command with a double quote ends early, PowerShell cannot read it, and the step does nothing. No message was shown.

| | Inline steps | Never ran |
|---|---|---|
| `0.1.1` | 44 | 24 |
| `0.1.2` before this audit | 49 | 25 |
| `0.1.2` now | 3 | 0 |

The other steps are scripts in `Executables\` now. The check builds each command the way AME does and stops the build when one is broken (static check).

What users of `0.1.1` did not get:

| Area | Did not happen |
|---|---|
| OneDrive | The step that removes the installer |
| Store and Xbox | Removal of the leftover folders |
| Defender | Removal of the Security app files, driver files and program folders |
| Edge | Uninstall step, folders, WebView2 repair, placeholder, block against a reinstall, server block |
| Tiny | Deleting the recovery image, protected update tasks, the component store trim |
| Tiny, Lite | The 0.5 ms timer program |
| Taskbar and Start menu | Clearing pins and jump lists, removing folders, keeping the PowerShell shortcut, removing dead shortcuts |
| Standard | Rebuilding the Windows Update folder |
| All | The report `C:\AtomOS-Report.txt` |

`CLEANUP.ps1` is a file and did run. It did part of the OneDrive and Edge work.

## 2. Profiles

Counted with `tools\simulate.js` for build 26100, Store and Defender kept on Lite and Standard.

| | Services turned off, `0.1.1` | `0.1.2` | App patterns, `0.1.1` | `0.1.2` |
|---|---|---|---|---|
| Tiny, all options unticked | 164 | 146 | 174 | 163 |
| Lite, all options ticked | 96 | 17 | 108 | 95 |
| Lite, all options unticked | 132 | 46 | 159 | 145 |
| Standard | 86 | 4 | 108 | 40 |

A lower number is not a weaker profile. Most of the services that are left alone now are Manual in Windows and do not run until something asks for them, so turning them off saved nothing and broke functions.

### 2.1 Tiny

- The component store trim, LZX compression, update block and recovery removal work now, so the disk use is lower than on `0.1.1`.
- The trim adds a few hundred MB after the supported cleanup. On the Windows 10 PC used for the read-only list it was 513 MB, and 157 MB in the backup folder of the store.
- The timer program starts on Windows 10 too.
- You will notice: updates and the Store cannot come back, .NET Framework 3.5 and language packs cannot be added online, and the first start after the installation may take longer.

### 2.2 Lite

- You will notice: VPN, Windows Hello, time sync, sensors, Remote Desktop, hotspot, backup programs and phone file transfer work.
- Laptops keep hibernation and power saving. Desktops get neither.
- The Wi-Fi switch works when Bluetooth is unticked.
- Windows Update, WebView2 updates and the Store are not blocked.
- Notifications, clipboard history and folder sharing from this PC are still off, as the wizard says.

### 2.3 Standard

- You will notice: Photos, Calculator, Camera, Snipping Tool, Paint, Terminal, codecs, notifications, clipboard history, Windows Hello and hotspot stay.
- Restore points, event logs, update history and `Windows.old` stay, and a restore point is made first.
- Nothing in Settings is locked by a policy that only Tiny or Lite needs.

## 3. Items and results

### 3.1 Tiny

| Item | Result | Reason | Source | Evidence |
|---|---|---|---|---|
| Supported cleanup before the trim | Done in `24-shrink`, no `DISM` after it. The cleanup runs before the optional parts are removed, and again after that when Windows waits for no restart | The store is no longer complete after the trim. Windows may refuse the cleanup while it waits for a restart (users report this) | [Component store](https://learn.microsoft.com/en-us/windows-hardware/manufacture/desktop/clean-up-the-winsxs-folder) | code read only |
| Removing the files of features that are off | **Not done** | Microsoft: they are not removed from Windows 10 devices, so the step would cost time and free nothing | [Disable-WindowsOptionalFeature](https://learn.microsoft.com/en-us/powershell/module/dism/disable-windowsoptionalfeature) | documented |
| Trim: only files with one hard link, servicing parts and side-by-side assemblies kept | Done | Everything else is shared with `System32` or loaded from the store | Same page as the cleanup | unit tested, static check |
| No trim while work is pending | Done, one-time startup task instead | Pending work needs the store | Same page | unit tested |
| LZX really applies | Done with `/F`, without files that are read early in the start | `compact` skips compressed files, and LZX there can stop the start | [Compact OS](https://learn.microsoft.com/en-us/windows-hardware/manufacture/desktop/compact-os), [boot files](https://wimlib.net/forums/viewtopic.php?f=1&t=444) | code read only |
| Update and Store servers | 37 names in a marked block of the hosts file | Extra layer. Services, tasks and policies are enough without it | [Windows 11 endpoints](https://learn.microsoft.com/en-us/windows/privacy/manage-windows-11-endpoints) | unit tested, static check |
| `ctldl.windowsupdate.com` | Never blocked | Root certificates come from there | Same page | static check |
| winget Store source | Removed on Tiny, the `winget` source stays | The Store servers do not answer | None needed | code read only |
| Paging file | Off, deleted at the next start, checked once after it, result in the report | It was in use while the playbook ran | [Paging file](https://learn.microsoft.com/en-us/troubleshoot/windows-client/performance/introduction-to-the-page-file) | code read only |
| Recovery image | Deleted only when Windows says that recovery is off | Otherwise the boot entry points to a missing file | [reagentc](https://learn.microsoft.com/en-us/windows-hardware/manufacture/desktop/reagentc-command-line-options) | unit tested |
| Defender driver files | `WdFilter.sys` and `WdBoot.sys` stay on the disk, their entries are removed | A boot driver entry without its file is a risk, and the gain is 1 MB | [ErrorControl](https://learn.microsoft.com/en-us/windows/win32/api/winsvc/nf-winsvc-createservicew) | code read only |

### 3.2 Lite

| Item | Result | Reason | Source | Evidence |
|---|---|---|---|---|
| Services | Turned off only when they start by themselves and Lite does not need them (§4) | A Manual service that never starts costs nothing | [Service guide](https://learn.microsoft.com/en-us/windows/iot/iot-enterprise/optimize/services) | documented, static check |
| Service grouping | Kept. Xbox services in their own process | Fewer processes. Whether Game Bar has trouble with grouping is not proven | [Service hosts](https://learn.microsoft.com/en-us/windows/application-management/svchost-service-refactoring), [sc config](https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/sc-config) | documented |
| Windows Security tray icon | Does not start when Defender is kept | One process less. Windows still shows the app in the Start menu; its warnings are off with the other notifications | None found that the protection depends on it | code read only |
| Reserved storage | Tried early and again near the end, state read back, real result in the report | Windows refuses while servicing work is pending | [Reserved storage](https://learn.microsoft.com/en-us/windows-hardware/manufacture/desktop/dism-storage-reserve) | documented |
| Paging file | Managed by Windows, small dumps | Windows sizes it by the dump type | [Dump options](https://learn.microsoft.com/en-us/troubleshoot/windows-server/performance/memory-dump-file-options) | documented |
| CompactOS and `/ResetBase` | Kept | Largest supported saving | [Compact OS](https://learn.microsoft.com/en-us/windows-hardware/manufacture/desktop/compact-os) | documented |
| SysMain | Stays on | Page combining turns it on anyway, and memory compression is reported to need it | [Enable-MMAgent](https://learn.microsoft.com/en-us/powershell/module/mmagent/enable-mmagent) | code read only |
| Device power | PCI Express, USB, SATA and wired adapters, desktops only, old values recorded | Costs battery and heat on laptops | Standard keywords of Windows network drivers | code read only |
| `RmSvc` | Tiny only | It also runs the Wi-Fi switch | Service guide above | documented |
| Windows Hello | Works | Policy, enrolment app and face files stay | None needed | static check |
| 0.5 ms timer | Windows 11 only | On Windows 10 a request helps only the program that made it | None from Microsoft for the older behaviour | code read only |
| `disabledynamictick` | Removed, an upgrade puts it back | Microsoft: for debugging only | [bcdedit](https://learn.microsoft.com/en-us/windows-hardware/drivers/devtest/bcdedit--set) | documented |

### 3.3 Standard

| Item | Result | Evidence |
|---|---|---|
| Everyday apps, codecs, sign-in and lock screen apps, optional features | Kept in both places where they were removed | static check |
| Notifications | On. The setting is in `16-ui` only | static check |
| Settings that were locked by a policy | Normal user settings, or left alone | static check |
| Hotspot and sharing | Services at the Windows start type | static check |
| Restore points | Kept, and one is made before the first change | code read only |
| No `/ResetBase`, CompactOS or component store work | Done. Reserved storage is not changed either | unit tested |

### 3.4 All profiles

| Item | Result | Source | Evidence |
|---|---|---|---|
| OneDrive | Removed with each user's folder. Desktop, Documents and Pictures point to the user folder first. Links are not followed | Owner decision L9 | unit tested |
| Package cache | Stays | Needed to repair programs | unit tested |
| Browser fails | Installer on the Desktop | None needed | code read only |
| Service backup | `.csv` and `.reg`, a new file every time, restore script in the toolkit | None needed | unit tested |
| Boot and system drivers | Only `WdFilter` and `WdBoot` are removed, only with Defender | None needed | static check |
| `HiberbootEnabled` | Right key: `Session Manager\Power` | Other place has no effect | code read only |
| `DisableWindowsConsumerFeatures` | Right name. Read by Enterprise and Education only | Windows policy list | documented |
| AI policies | Two invented names removed, documented ones used | [WindowsAI policies](https://learn.microsoft.com/en-us/windows/client-management/mdm/policy-csp-windowsai) | documented |
| Game Bar values | Invented name removed. Game Bar works when Xbox is kept | None needed | static check |
| WebView2 | Install and update allowed by policy | [Edge Update policies](https://learn.microsoft.com/en-us/deployedge/microsoft-edge-update-policies) | documented |
| Supported builds | 9 real builds | [Windows 11 releases](https://learn.microsoft.com/en-us/windows/release-health/windows11-release-information) | documented |
| Graphics driver timeouts | Windows default | [TDR keys](https://learn.microsoft.com/en-us/windows-hardware/drivers/display/tdr-registry-keys): for driver development | documented |
| Values without a source | About 100 registry values and 30 services removed, 41 values and 1 service added. An upgrade puts the Windows value back | No source found | static check |
| Mouse input for background windows | 20 ms on Windows 11 | The function is from Microsoft. The value names are **not documented** | code read only |
| New Outlook and Dev Home | Do not come back silently | [Outlook control](https://learn.microsoft.com/en-us/microsoft-365-apps/outlook/get-started/control-install) | documented |
| Automatic drive encryption | Off for drives that are not encrypted | [BitLocker for PC makers](https://learn.microsoft.com/en-us/windows-hardware/design/device-experiences/oem-bitlocker) | documented |
| Laptop or desktop | One function: case type first, battery second | None needed | unit tested |
| `NoPendingUpdates` | Added. It blocks only updates that are downloaded and not installed, so an upgrade from Tiny is possible | AME Wizard source | code read only |
| Errors visible | Log and report, in every Windows language, without user names | None needed | unit tested |

## 4. Lite: what still starts by itself

| Services | Why they stay |
|---|---|
| `RpcSs`, `DcomLaunch`, `LSM`, `SamSs`, `Power`, `PlugPlay`, `ProfSvc`, `UserManager`, `gpsvc`, `EventLog`, `Schedule`, `SystemEventsBroker`, `BrokerInfrastructure`, `CoreMessagingRegistrar`, `TimeBrokerSvc`, `KeyIso` | Windows core. Sign-in and every app need them |
| `StateRepository`, `camsvc`, `UdkUserSvc`, `Appinfo` | Start menu, Settings, app permissions, elevation prompt |
| `BFE`, `mpssvc`, `Dhcp`, `Dnscache`, `nsi`, `netprofm`, `Wcmsvc`, `WlanSvc`, `WinHttpAutoProxySvc`, `iphlpsvc` | Network and firewall |
| `Audiosrv`, `AudioEndpointBuilder` | Sound |
| `CryptSvc`, `Winmgmt`, `LanmanWorkstation` | Signatures for installers, drivers and updates; hardware tools and launchers; folders on other PCs |
| `UsoSvc`, `DoSvc`, `wuauserv` | Windows Update |
| `SysMain` | Memory compression and page combining |
| `EventSystem`, `SENS`, `StorSvc`, `DispBrokerDesktopSvc`, `NPSMSvc`, `sppsvc` | Sign-in events, storage, displays, media keys, activation |
| `DusmSvc` | Metered networks: Windows Update holds downloads back on them. Microsoft [advises against](https://learn.microsoft.com/en-us/windows/iot/iot-enterprise/optimize/services) turning it off |
| `TextInputManagementService` | Typing in Windows 11. Users report sign-in trouble without it |
| `WinDefend`, `WdNisSvc`, `wscsvc`, `SecurityHealthService` | Only when you keep Defender |
| `Spooler`, `bthserv` | Only when you tick printing or Bluetooth |
| `WSearch`, `CDPSvc`, `CDPUserSvc`, `WpnService`, `WpnUserService` | Only when you tick search: the search app and the calendar need them |
| `edgeupdate` | Security updates of WebView2 |
| `InventorySvc` | Tells Windows Update whether a new Windows version fits this PC |
| `WpnUserService` on Windows 10 | "Network & Internet" in Settings [does not open](https://github.com/undergroundwires/privacy.sexy/issues/110) without it |
| Services of the graphics card | Vendor control panel and settings |

On the desktop: Explorer, Start menu, shell experience, text input, window manager, font host, runtime broker, sound process while sound plays, the vendor's graphics process, the 0.5 ms timer program (Windows 11), and Defender when kept. This list is general knowledge and was not measured.

Turned off on Lite although they start by themselves in Windows: telemetry, diagnostics, program compatibility, link tracking, maps, mail and contact sync, clipboard history, old network names, folder sharing from this PC, health and AI services, the network counter `Ndu`, and `webthreatdefusersvc`, which watches where the Windows password is typed. `AppXSvc` starts when an app is installed. Without search also nearby sharing and the notification platform.

## 5. New problems found

| Problem | State |
|---|---|
| A second run on a trimmed Tiny, or a change from Tiny to Lite, would have used `DISM` on an incomplete component store | Fixed: the trim is marked, and later runs skip it |
| The 0.5 ms timer, "no core parking" and the "never sleep" timeouts stayed after a change to Standard | Fixed, unit tested |
| The last cleanup would have emptied a whole drive when `TEMP` pointed to it, for example `D:\` | Fixed, unit tested |
| An error for one user made the OneDrive step delete the folder of the other users before their Desktop was moved back | Fixed, unit tested |
| Shortcuts with Arabic letters in the path counted as dead on an English Windows and were deleted | Fixed, unit tested |
| Taking over the permissions of a folder could also change folders that it links to | Fixed, unit tested |
| After `0.1.1`, the network settings on Wi-Fi and wired adapters stayed changed on Lite desktops | Fixed, unit tested |
| The report showed a false difference on every PC, and did not show a lost search service | Fixed, unit tested |
| Comments in another encoding in the hosts file were damaged | Fixed, unit tested |
| Folders on other PCs depended on a service without a start trigger (`LanmanWorkstation` on Manual) | Fixed: Windows default |
| An upgrade kept many values of the older version, for example on Standard after Tiny | Fixed: `Restore-Defaults.ps1` |
| The update block of Edge also held Windows Update and telemetry servers on every profile | Fixed |
| All tasks in the folder `PI` were switched off, also the one that installs [new Secure Boot certificates](https://support.microsoft.com/en-us/topic/registry-key-updates-for-secure-boot-windows-devices-with-it-managed-updates-a7be69c9-4634-42e1-9ca1-df06f43f360d) | Fixed |
| Account sign-in service off on Lite and Standard when the Store is removed. Office needs it | Fixed: Tiny only |
| The wallpaper step also deleted shortcuts of Office, Calculator and Paint | Fixed |
| 17 clear errors in `PostInstall`, for example reverts with wrong start types | Fixed, code read only |
| Six graphics scripts did nothing on a PC with one graphics card | Fixed, unit tested |
| The Intel graphics preset has no revert for `Scaling` and `MSISupported` | Open |
| Four AMD tweak files turned off the thermal throttling of the graphics card | Fixed: the line is gone from all four |
| The empty Edge folder on Lite and Standard makes Windows updates fail with [`0x800f0922`](https://learn.microsoft.com/en-us/answers/questions/438288/upgrade-to-20h2-fails-due-to-microsoftedgestandalo) | Fixed: the folder is deleted. Only Tiny blocks it |
| `DisableStoreApps` stops every Store app on Enterprise and Education, winget too | Fixed: not used any more |
| Writing `nx` made BitLocker ask for the recovery key | Fixed: not written |
| Programs started by a script had no time limit, for example `icacls` and the restore point | Fixed, unit tested. `DISM`, CompactOS and LZX stay without one |
| The trim followed links to folders outside the store | Fixed, unit tested |
| The Print Screen key opened the removed Snipping Tool on Windows 11 (Tiny, Lite) | Fixed |
| Wallpaper: writing into a picture of Windows also changed the copy in the component store | Fixed: the file is replaced |
| 12 more values that Windows never reads | Removed |

Limits that stay:

- Windows Update and Defender services that Tiny or Remove Defender deleted do not come back with an upgrade.
- Apps that Standard removed in `0.1.1` do not come back by themselves.
- Scheduled tasks that Tiny deleted in `0.1.1` do not come back.
- After Tiny has trimmed the component store, Lite and Standard cannot get updates on that Windows. Only a repair install or a new install helps.
- After `0.1.1`, an upgrade cannot tell a service or task that the playbook turned off from one that you turned off yourself. It goes back to the Windows value. From `0.1.2` on it can.
- LZX compression is never stopped inside a folder. After 90 minutes no new folder is started.
- `wevtutil`, `reg` and `powercfg` calls have no time limit. They work on local data only.
- An upgrade does not change hardware GPU scheduling and long file paths, because users set these too.
- The Windows start types of `InventorySvc`, `whesvc`, `WSAIFabricSvc` and `PcaSvc` are not proven by a Microsoft page.

### 5.1 Independent reviews

Two reviewers read all changes without knowing the reasons for them. Every finding was checked in the code.

| Review | Findings | Fixed | Not changed |
|---|---|---|---|
| Task files, tools, toolkit | 1 serious, 6 medium, 9 small | 13 | 3: values that users set themselves, tasks that cannot come back, night light without search (users report it, not proven) |
| Scripts and start of Windows | 8 medium, 15 small | 17 | 6, see below |

Not changed, or only in part, from the second review:

- The upgrade turns services and tasks back on that a user may have turned off: two findings, listed as a limit above.
- The folder settings of the default profile are not touched: OneDrive never changes them there.
- A few waits had no time limit. The second pass added them (§7.4).
- Exit codes of `powercfg` are not checked for the power plan settings.
- The two unused files were deleted after the owner decided (§6).

### 5.2 Third-party programs in the toolkit

- 34 `.exe`, 25 `.dll`, 1 `.msix` and 20 `.pow` files. Nothing was deleted.
- Signed by their makers: Autoruns, PsExec, the interrupt tools and the Store package (Microsoft), NVIDIA Control Panel, NVCleanstall, LatencyMon, dpclat, OOSU10, ParkControl, Process Lasso, Lightshot, Alt-Tab Terminator, the photo viewer, UnparkCpu and Brave.
- Not signed: 7-Zip, Winaero Tweaker, WPD, MSI Utility, Power Settings Explorer, NSudo, Profile Inspector, the AMD tools, the timer programs and one Edge remover. Two Edge removers and Device Cleanup have a signature that Windows does not trust.
- Only one licence file exists, for 7-Zip in the Radeon tool.
- The 20 power plans carry only the name of their maker. No permission to pass them on was found.

## 6. Decisions of the owner

| Question | Decision | State |
|---|---|---|
| AMD files without thermal throttling | Take the line out. No toolkit file may turn off heat protection | Done |
| Power plans of others | Keep them, name the makers, and write that no licence was found | Done in the [toolkit document](../../reference/POSTINSTALL_TOOLKIT.md) |
| `6 Tools\01 WinUtil.lnk` | Keep it, and write that it downloads and runs a script from the internet as administrator | Done, same document |
| `APPX-REMOVER.ps1`, `WALLPAPER.bat` | Delete, after a check that nothing uses them | Done |
| `Push.bat` | Complete its list of files | Done, not run |
| The vault | After the release | Not started |

## 7. Second pass: every option, step and failure

### 7.1 Combinations

`matrix` ran the task files on paper for every choice in the wizard, on every supported build, for a new install, a second run, and upgrades from `0.1.0` and `0.1.1` (static check).

| Item | Number |
| --- | --- |
| Wizard combinations | 384 |
| Builds | 9 |
| Start and end states | 11,232 |
| Values compared | 6,394,896 |

| Difference found | Number | What was done |
| --- | --- | --- |
| Tiny does less than Lite | 12 | Intended: update delay, long paths and the small crash dump mean nothing on Tiny, and the marks of the profile |
| Same value written twice | 14 | Intended: a service is stopped before it is deleted, and search puts back what was turned off before |
| Standard stricter than Lite | 5 | Intended: marks of the profile and the search settings |
| App missing after an upgrade, mostly from Tiny | 130 | Cannot be fixed: the package is gone. Listed as a limit |
| Task missing after an upgrade from Tiny | 17 | Cannot be fixed. Listed as a limit |
| Service missing after an upgrade from Tiny | 21 | Cannot be fixed. Listed as a limit |
| Task was off before the upgrade | 19 | `Restore-Defaults.ps1` turns them on again |
| The four repair tasks of Windows Update stayed off after an upgrade | 4 | Fixed |

The paper run does not know the hardware. Laptop or desktop, and wired or Wi-Fi, are decided in `Set-DevicePower.ps1`. That script ran with made-up hardware for each case (unit tested).

### 7.2 Daily use, step by step

"works" means: no step turns off what it needs. Read from the services, drivers, apps and policies of the end state (static check, code read only). Not run on a live Windows.

| Use | Tiny | Lite | Standard |
| --- | --- | --- | --- |
| Start, sign in with password | works | works | works |
| Sign in with PIN | works | works | works |
| Fingerprint, face | off | works | works |
| New user account | works | works | works |
| Lock and unlock | works | works | works |
| Network cable, Wi-Fi | works | works | works |
| Windows VPN | off | works | works |
| Mobile hotspot | off | works | works |
| Open folders of another PC | works | works | works |
| Share folders of this PC | off | off | works |
| Sound, microphone, camera, USB drive | works | works | works |
| Phone over USB | off | works | works |
| Second screen, brightness | works | works | works |
| Night light | off | only with search ticked | works |
| Bluetooth keyboard at the sign-in screen | only when ticked | only when ticked | works |
| Settings, Start menu, taskbar | works | works | works |
| Search from Start | only when ticked | only when ticked | works |
| Notifications | off | off | works |
| Copy and paste | works | works | works |
| Clipboard history (Win+V) | off | off | works |
| Screenshot | Print Screen key copies the screen | same as Tiny | Snipping Tool |
| Printing | only when ticked | only when ticked | works |
| EXE and MSI installers, Visual C++, WebView2 | works | works | works |
| .NET Framework 3.5 | cannot be added | works | works |
| winget | works | works | works |
| Store | off | when kept | when kept |
| Graphics driver | works | works | works |
| Windows Update, yearly update | off | works, delayed | works |
| Steam, Epic | works | works | works |
| Xbox app | off | when kept | when kept |
| Vanguard, FACEIT, Easy Anti-Cheat, BattlEye | not supported | with Keep Defender | with Keep Defender |

The Windows services that stay on were checked against the services they need (static check, Windows 10 22H2). Only side functions that are Manual lose something: fax, work folders, peer networking and UPnP hosting. No service that starts by itself is left without one it needs.

Night light needs the Connected Devices user service ([Microsoft answer](https://learn.microsoft.com/en-us/answers/a/7745189)). On Lite without search that service is off, so fewer processes run. To get it back: tick search, or run `Restore Service Start Types from Backup.bat`.

### 7.3 Can Windows still start?

| Step | Profile | When it stops halfway or the power fails | Why Windows still starts |
| --- | --- | --- | --- |
| Boot and system drivers | Tiny, Remove Defender | Entries of `WdFilter` and `WdBoot` are gone or still there | Both files stay on the disk, so either state is valid |
| `bcdedit` | all | One value set, the next not | Each value is valid alone. No value for early launch protection or signatures is written. `nx` is not written, because BitLocker checks it ([list](https://learn.microsoft.com/en-us/windows/security/operating-system-security/data-protection/bitlocker/bcd-settings-and-bitlocker)) |
| `recoveryenabled no` | Tiny | Set, and the image still there | It only stops the automatic repair |
| Recovery image | Tiny | Recovery off, image still there | The image is deleted only after Windows says that recovery is off |
| Waiting updates | all | Not touched | While an update waits, cleanup, `DISM` and the trim are skipped, and the trim runs at a later start |
| Component cleanup by `DISM` | Tiny, Lite | Windows goes on at the next start | It is the supported way and is never stopped by the playbook |
| Component store trim | Tiny | Some files deleted, some not | Only files with one name are deleted. Files that Windows runs have a second name in `System32`. Manifests, the servicing parts, common controls, GDI+ and the Visual C++ runtime stay. The mark that forbids `DISM` is written first |
| LZX compression | Tiny | A file is compressed or not | `compact` writes a new copy of each file. Files that are read before the file system driver runs are left out |
| CompactOS | Tiny, Lite | Some files compressed | Supported by Windows |
| Deleted files in `System32` | Tiny, Remove Defender | Some left | Security app files, OneDrive setup, update programs. No start file |
| Edge folder | Tiny | Folder with or without the block | Not used at the start |
| Paging file | Tiny | Setting written, file still there | Windows starts without one. The file goes at the next start |

`Trim-ComponentStore.ps1 -Analyze` on a real Windows 10 22H2 (deletes nothing, static check): 15,219 files with 512.6 MB, and 1,985 files with 157.3 MB in the backup folder. No candidate is a loaded module, the file of a service or a running driver. The driver files in the list are update copies in the folders `r`, `f` and `n`.

Sizes on the same PC, for comparison: `System32` 8,036 MB (4,806 MB of it drivers), `WinSxS` 6,035 MB, `SysWOW64` 1,037 MB, `Installer` 789 MB, Delivery Optimization cache 697 MB, .NET 551 MB, `assembly` 389 MB, `Fonts` 348 MB, `Containers` 68 MB. Tiny deletes the Delivery Optimization cache, `Containers` and, on Windows 11, `servicing\LCU`. Drivers, fonts, .NET and `Installer` stay: hardware, text and programs need them.

### 7.4 When something goes wrong

Every step runs inside one function that catches the error, writes it to the log and goes on. The table shows what is special.

| Script | Second run | No internet | Nothing found | File in use or no permission | Stopped halfway | Longest wait |
| --- | --- | --- | --- | --- | --- | --- |
| `Save-State` | Stops a trim that still runs. New backup file, the first one stays | same | same | Step logged | Old options are cleared first, so no wrong profile | 10 minutes (restore point) |
| `Restore-Defaults` | Only values that still hold the old AtomOS value | same | Skipped on a new install | Value logged, the rest goes on | Next run goes on | none needed |
| `Clean-Servicing` | Skipped after a trim | same | Counts 0 | Windows refuses, real state logged | Windows finishes it at the next start | none, `DISM` is never stopped |
| `Trim-ComponentStore` | Finds only new files | same | 0 files | Files in use stay | Mark is written first | 1 hour for other servicing work, then again at the next start. At most 5 starts |
| `Compress-System` | Compresses again | same | Folder with a link inside left out | File left out | Files stay valid | No new folder after 90 minutes |
| `Set-TinyStorage` | Same result | same | Counts as done | File goes at the next start | Setting and file are independent | 5 minutes (`reagentc`), 15 per folder |
| `Block-WindowsUpdate` | Block is replaced, not added twice | same | Counts as done | Logged | Hosts file is written in one go | 15 minutes per folder |
| `Set-DevicePower` | Oldest value is kept | same | No card: nothing to do | Logged for each card | Old value is saved before the change | none needed |
| `Set-Timer` | Same task again | same | Logged | Logged | Task without program does nothing | seconds |
| `Set-Shell` | Same result | same | Nothing to do | Item stays | Next item | none needed |
| `Remove-OneDrive` | Nothing left to do | same | Counts 0 | Rest is named in the log | User folders are moved back before the delete | 1 minute per uninstaller |
| `Remove-Edge` | Nothing left to do | WebView2 is not repaired, logged | Skipped | Rest is named in the log | Next run goes on | 2 minutes, download and WebView2 setup 5 and 10 |
| `Remove-DefenderFiles` | Nothing left to do | same | Counts as done | Rest is named in the log | Services are gone first, so nothing looks for the files | 15 minutes per folder |
| `Remove-StoreFiles` | Nothing left to do | same | 0 folders | Rest is named in the log | Only folders without an owner go | 15 minutes per folder |
| `Repair-Search`, `Repair-Winget` | Skipped when present | same | Skipped | Logged | Windows service finishes or drops it | 5 minutes per app |
| `Install-Browser` | "already installed" | Installer or download file on the Desktop | same | Logged | Next run goes on | 10 minutes per way |
| `Copy-PostInstall` | Merges | same | Logged | File left out after one retry | Rest is copied at the next run | 10 minutes |
| `WALLPAPER-APPLY` | Same picture | same | Skipped | Logged | New picture has another name until it is complete | none needed |
| `CLEANUP` | Nothing left to do | same | Counts as done | Files in use stay | Next run goes on | 10 minutes (disk cleanup) |
| `Restore-AntiCheat` | Only old values | same | Skipped on a new install | Logged | Next run goes on | none needed |
| `Write-Report` | New report | same | Shows `unknown` | Logged | No report, the log is there | none needed |

| Condition | Result |
| --- | --- |
| Windows in Arabic, German or another language | Groups are named by number, not by name. No script reads translated text (static check) |
| User name with spaces or Arabic letters | Paths are quoted; unit tested with made-up users |
| Windows not on drive C | Every path comes from Windows (static check) |
| 4 GB of memory | Lite and Standard keep the paging file. Tiny can run out of memory: a script on the Desktop turns the paging file on |
| No battery | Counts as a desktop, unless the case type says laptop |
| `TEMP` on another drive | Emptied only when the folder is named `Temp` or `Tmp` |
| Path that is empty, a drive root, the Windows folder or a user folder | Refused before every deletion (unit tested) |
| Group policy refuses scripts | The first step fails and the wizard stops. Nothing is changed (code read only) |
| User folder on another drive | OneDrive is removed there too |
| Update and Store servers | Blocked on Tiny only. `ctldl.windowsupdate.com` never |

### 7.5 Reviews of the second pass

New reviewers read each part without knowing the earlier results. Every finding was checked in the code. "Described" means that the behaviour stays and the documents or the wizard now say it.

| Round | Part | Serious | Medium | Small | Fixed | Described | Not changed |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | Tiny | 0 | 3 | 5 | 8 | 0 | 0 |
| 1 | Lite | 1 | 6 | 6 | 9 | 2 | 2 |
| 1 | Standard | 3 | 6 | 6 | 9 | 4 | 2 |
| 1 | Upgrade and change of profile | 0 | 5 | 12 | 11 | 3 | 3 |
| 1 | Start of Windows | 0 | 3 | 3 | 2 | 2 | 2 |
| 1 | Failures | 0 | 2 | 7 | 8 | 0 | 1 |
| 2 | Tiny and Lite | 0 | 1 | 3 | 3 | 1 | 0 |
| 2 | Standard, upgrades, texts | 0 | 6 | 5 | 4 | 6 | 1 |
| 3 | All scripts and task files | 0 | 2 | 1 | 2 | 1 | 0 |

The serious ones:

| Finding | State |
| --- | --- |
| "Network & Internet" in Settings does not open on Windows 10 without `WpnUserService` (Tiny, Lite) | Fixed: it stays on in Windows 10 |
| Favorites and passwords saved in Edge were deleted without a warning (all profiles) | Fixed: the files stay on Lite and Standard. The wizard and README say to export them, and that Tiny deletes them |
| Windows Update may not offer a new Windows version while the compatibility check is off (Lite, Standard) | Fixed: the check stays on |
| "Enroll now" for Windows 10 security updates can be missing without `DiagTrack` | Described in the README, with the way back. Reports of users, not proven |

Not changed, with the reason:

- Core parking on Ryzen X3D with two chiplets after `0.1.1`: the value of the AMD driver is not known, so the old value stays. The README says to install the driver again.
- NetBIOS name helper and interrupt moderation on Lite, three power logs, the lid setting and the power plan in use at the time: no proven harm.
- The browser step can wait 10 minutes when the internet is gone. Ending it earlier could stop an installer that still works.
- The old Edge app of Windows 10 stays registered without its files. Its folder has to go, because Edge is removed on every profile.
- Cached lock screen pictures are deleted, so that the new picture shows.
- Shell packages of Windows 11 (`UndockedDevKit`, `LKG`) go when search is unticked, as in `0.1.1`. No report of harm was found, and no proof that there is none.
