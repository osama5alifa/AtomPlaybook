<div align="center">

<img src="https://pub-9bfd8baebd2648a7918dc48ef27bafd0.r2.dev/Banner4.png" alt="AtomOS" width="100%" />

</div>

# Atom Playbook

Atom Playbook (`AtomOS`) is an AME Wizard playbook for Windows 10 and 11, for people who want a lighter, lower-latency PC, mainly for games. It removes preinstalled apps, OneDrive and Microsoft Edge, turns off background services and telemetry, and applies performance settings. Much of this is permanent. Read [Caveats](#6-caveats) first.

| Fact | Value |
|---|---|
| Version | `0.1.2`, 2026-12-22 |
| Platform | Windows 10 and 11, x64, 9 supported builds from 19044 to 28000 |
| Stack | AME Wizard playbook: XML manifest, YAML task files, Windows PowerShell 5.1, batch and registry files |
| Licence | [MIT](LICENSE) |
| Download | [GitHub releases](https://github.com/osama5alifa/AtomPlaybook/releases) · [Website](https://www.atom-os.com/) |
| Docs | [Index](docs/README.md) · [Product](docs/01_PRODUCT.md) · [Architecture](docs/02_ARCHITECTURE_AND_CORE.md) · [Operations](docs/03_BUILD_AND_OPERATIONS.md) · [Changelog](CHANGELOG.md) |

## 1. How it works

1. You open the `.apbx` in [AME Wizard](https://ameliorated.io). The wizard checks the build and the requirements.
2. You pick a profile, a browser, the features to keep, and what happens to the Store, Xbox and Defender.
3. The playbook runs its task files with TrustedInstaller rights. A failed step does not stop the rest. It is logged.
4. It writes `C:\AtomOS-Report.txt`, with the steps that failed, and the PC restarts.

## 2. What it does

- **Three profiles:** Tiny, Lite (default) and Standard.
- **Actions:** 994 actions in `main.yml` and 25 task files ([full list](docs/reference/ACTIONS.md)).
- **Services:** sets or removes up to 152 services on Tiny, 28 to 47 on Lite and 13 on Standard ([table](docs/reference/SERVICES.md)). Their start types are saved first.
- **Settings:** every registry value, with its effect and source, is in the [settings list](docs/reference/SETTINGS.md).
- **Apps:** removes promoted apps, OneDrive and Edge on every profile. Tiny and Lite also remove everyday apps such as Photos and Calculator.
- **Privacy:** turns off telemetry, advertising ID, suggestions, location, activity history, Copilot and Recall.
- **Latency (Tiny, Lite):** 0.5 ms timer program, scheduler, power, graphics and network settings.
- **Disk:** cleans up on every profile. Tiny and Lite also turn off reserved storage and compress system files.
- **Toolkit:** copies manual tools and revert scripts to the Desktop.

| | **Tiny** | **Lite** (default) | **Standard** |
| --- | --- | --- | --- |
| Intent | Dedicated gaming box | Daily driver | Clean Windows |
| Defender | removed | your choice | your choice |
| Store and Xbox | removed | your choice | your choice |
| Windows Update | removed permanently | notify, deferred | Windows default |
| Anti-cheat games (Valorant, FACEIT) | not supported | with Keep Defender | with Keep Defender |
| Photos, Calculator, Snipping Tool, Terminal | removed | removed | kept |
| Notifications | off | off | on |
| 0.5 ms timer | yes | Windows 11 | no |
| Virtualization-based security | off | Windows default | Windows default |
| Paging file | none | Windows managed | Windows managed |
| Recovery environment | removed | kept | kept |
| Restore points | off, deleted | off, deleted | kept |
| Compression | CompactOS + LZX | CompactOS | none |

Every row: [profile comparison](docs/reference/PROFILE_COMPARISON.md). Tiny is the extreme tier and is not supported.

## 3. What it never does

- It never removes App Installer (winget).
- It never installs AtomToolBox.
- It never turns off virtualization-based security, Memory Integrity, the hypervisor or CPU mitigations on Lite or Standard.
- It never uses its own kernel driver (`UseKernelDriver` is `false`).
- It never blocks Windows Update on Lite or Standard.
- It never creates a backup of your files before it deletes them.

## 4. Options

| Option | Default | Effect |
|---|---|---|
| Profile: Tiny, Lite, Standard | Lite | How much is removed and changed |
| Browser: None, Brave, Firefox, Chrome | Brave | Installs the browser silently. Edge is removed in every case |
| Keep Bluetooth | Unticked | Unticked turns Bluetooth off on Tiny and Lite |
| Keep Printing | Unticked | Unticked turns printing and scanning off on Tiny and Lite |
| Keep Windows Search | Unticked | Unticked turns search off on Tiny and Lite. Ticked keeps the Windows parts and services search needs. Standard always keeps search |
| Store and Xbox: Keep, Remove | Keep | Tiny always removes them |
| Defender: Keep, Remove | Keep | Tiny always removes it |

Details and undo: [01 §5](docs/01_PRODUCT.md#5-options-and-their-effects).

## 5. Requirements and install

**Requirements**

- Windows 10 or 11, x64, on a [supported build](docs/02_ARCHITECTURE_AND_CORE.md#71-supported-builds).
- AME Wizard.
- An internet connection, the Windows Security protection toggles switched off, no third-party antivirus, and the PC plugged in.
- No pending reboot or Windows updates.
- A backup of your files, or a virtual machine snapshot.
- For anti-cheat games: TPM 2.0, Secure Boot, virtualization and IOMMU enabled in the BIOS, as the game requires.

**Install**

1. Back up your files. A fresh Windows installation or a snapshot is recommended.
2. Install Windows updates and restart.
3. Open AME Wizard and drag in the `.apbx`.
4. Choose your options and start. Keep the window open. Tiny takes longest because of its compression pass.
5. After the restart, read `C:\AtomOS-Report.txt`.

Upgrading from an earlier version: see [01 §4.6](docs/01_PRODUCT.md#46-upgrading-from-009-010-or-011).

## 6. Caveats

These apply to **every profile** unless stated otherwise.

| Warning | Detail |
| --- | --- |
| **OneDrive files are deleted** | The `OneDrive` folder in every user profile is deleted permanently, without the Recycle Bin. Anything not uploaded is lost. If OneDrive backup moved Desktop, Documents or Pictures into that folder, those files go too, and the folders point to your user folder again. Copy your files elsewhere first |
| **Restore points are deleted (Tiny, Lite)** | All restore points and shadow copies of the Windows drive are removed, and System Restore is off. Standard keeps them and makes a new one first |
| **Old Windows and logs are deleted (Tiny, Lite)** | `Windows.old`, event logs and update leftovers. Installed updates can no longer be uninstalled. Every profile deletes temporary files and caches |
| **Apps are removed by name pattern** | Includes installed apps whose package name matches, for example anything containing `Copilot`. Mail and Calendar, People, Skype, the Office hub and Solitaire go on every profile. On Tiny and Lite also **Sticky Notes with every note that is not synced**, Photos, Calculator, Camera, Snipping Tool, Spotify, Disney+, Teams, the new Outlook and Terminal |
| **Pinned items are cleared (Tiny, Lite)** | Taskbar pins, jump lists, recent items and some Start menu folders |
| **Microsoft Edge is removed** | Even if you choose no other browser. On Lite and Standard a yearly Windows update can bring it back. **On Tiny the favorites and passwords saved in Edge are deleted.** Export the passwords from Edge to a file before you install, on every profile: Edge can lock them so that no other program reads them. On Lite and Standard the files stay on the disk, and a new browser can usually import the favorites. Edge was also the PDF viewer: with no other browser, PDF files do not open. Links that Windows opens only in Edge, such as some help links in Settings, no longer open |
| **Some settings are locked** | Diagnostic data, advertising ID and similar switches in Settings show "managed by your organization". The Windows Insider page is locked too |
| **Windows 10 security updates (ESU)** | The "Enroll now" link may be missing while the telemetry service is off. Enroll before you install. If you did not, run `7 Reverts & Fixes\Privacy\Telemetry\Revert DiagTrack.bat`, restart and look in Windows Update again |
| **Looks and names change** | New wallpaper and lock screen picture, dark mode. Registered owner and manufacturer become "Project Atom" and drive C: is renamed |
| **Folder sharing is off (Tiny, Lite)** | Other PCs cannot open folders or printers of this PC. Opening folders on other PCs works |
| **Ryzen X3D with two chiplets, after 0.1.1** | Core parking can stay off, because the value of the AMD driver is not known. Install the AMD chipset driver again |
| **Remove Store and Xbox** | Store apps that stay, such as Photos on Standard, get no more updates. A later run with Keep does not bring the Store back |
| **Tiny is destructive** | No Defender, Store, paging file or recovery environment, and Windows Update is removed permanently. Without a paging file Windows can run out of memory. Windows component files are deleted, so nothing that needs them can be added later. Going back needs a Windows reinstall |
| **Bluetooth keyboard or mouse** | Tick Bluetooth. Without it Tiny and Lite have no keyboard at the sign-in screen after the restart, unless a USB keyboard is connected |
| **Know your Windows password (Tiny)** | A PIN, face or fingerprint can stop working on newer PCs. The sign-in screen then asks for the password |
| **Security is reduced** | Elevation prompts are silent on Tiny and Lite. Tiny also turns off CPU mitigations and virtualization-based security. Removing Defender cannot be undone by the playbook, and the Windows Security page in Settings then opens nothing |

- There is no full uninstall. Some changes have [revert scripts](docs/01_PRODUCT.md#72-revert-scripts).
- This version was not run on a live Windows. What was checked instead is in [VERIFICATION](docs/releases/0.1.2/VERIFICATION.md).

## 7. Build and layout

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File tools\build_apbx.ps1
```

The check needs Node.js and once `npm install` in `tools\`. The build runs the check first and replaces an existing package of the same version. See [03](docs/03_BUILD_AND_OPERATIONS.md).

| Path | Contents |
|---|---|
| `playbook.conf` | Version, supported builds, requirements, wizard pages |
| `Configuration\` | `main.yml` and the task files |
| `Executables\` | PowerShell and batch scripts used by the actions |
| `PostInstall\` | Toolkit copied to the Desktop |
| `Images\` | Wizard icons and wallpaper |
| `tools\` | Check, build and report scripts |
| `docs\` | Documentation |

## 8. Release files

| File | Size | SHA-256 |
|---|---|---|
| `AtomPlayBookv0.1.2.apbx` | 107,826,517 bytes (102.8 MB) | `9df34ba3276caad9462528f1543405a6429e6372108c0d35f3d54522d45938de` |

Compare the SHA-256 of your download before you open it: `Get-FileHash AtomPlayBookv0.1.2.apbx`.

## 9. Troubleshooting

| Problem | Fix |
|---|---|
| The wizard refuses to start | Meet the requirements in §5 |
| No browser after installation | Check `BrowserInstall` under `HKLM\SOFTWARE\Project Atom`, then run the `Install` file on the Desktop |
| Network icon or Wi-Fi does not work | Run `Fix Network Icon (Enable Network Services).bat` or `Fix WiFi.bat` in `PostInstall\7 Reverts & Fixes\Fixes\Network` |
| VPN, folder sharing, Bluetooth or notifications are missing | Use the switches in `PostInstall\7 Reverts & Fixes\ToolBox`, or run `Restore Service Start Types from Backup.bat` in `System\Services` there |
| Night light does not work on Lite | It needs a service that is off when search is unticked. Run `Restore Service Start Types from Backup.bat` |
| Something did not change | See `FAILED STEPS` in `C:\AtomOS-Report.txt` |
| Crashes on Tiny when memory is full | Run the paging file script in `PostInstall\0 Start` |
| An anti-cheat game does not start | Not possible on Tiny. On Lite or Standard check Keep Defender and the BIOS settings |

[Issues](https://github.com/osama5alifa/AtomPlaybook/issues)

Not affiliated with Microsoft or Ameliorated LLC. Windows is a trademark of Microsoft Corporation. Credits: [AME Wizard](https://ameliorated.io), [7-Zip](https://7-zip.org/) and AtomToolBox.
