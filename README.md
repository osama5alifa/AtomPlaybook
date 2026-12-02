<div align="center">

<img src="https://pub-9bfd8baebd2648a7918dc48ef27bafd0.r2.dev/Banner4.png" alt="AtomOS" width="100%" />

</div>

# Atom Playbook

Atom Playbook (`AtomOS`) is an AME Wizard playbook for Windows 10 and 11, for people who want a lighter, lower-latency PC, mainly for games. It removes preinstalled apps, OneDrive and Microsoft Edge, turns off background services and telemetry, and applies performance settings. Much of this is permanent. Read [Caveats](#6-caveats) first.

| Fact | Value |
|---|---|
| Version | `0.1.0`, 2026-12-01 |
| Platform | Windows 10 and 11, x64, 20 supported builds from 19044 to 28000 |
| Stack | AME Wizard playbook: XML manifest, YAML task files, Windows PowerShell 5.1, batch and registry files |
| Licence | [MIT](LICENSE) |
| Download | [GitHub releases](https://github.com/osama5alifa/AtomPlaybook/releases) · [Website](https://www.atom-os.com/) |
| Docs | [Index](docs/README.md) · [Product](docs/01_PRODUCT.md) · [Architecture](docs/02_ARCHITECTURE_AND_CORE.md) · [Operations](docs/03_BUILD_AND_OPERATIONS.md) · [Changelog](CHANGELOG.md) |

## 1. How it works

1. You open the `.apbx` in [AME Wizard](https://ameliorated.io). The wizard checks the build and the requirements.
2. You pick a profile, a browser, the features to keep, and what happens to the Store, Xbox and Defender.
3. The playbook runs its task files with TrustedInstaller rights. Failed actions are skipped without a message.
4. It writes `C:\AtomOS-Report.txt`, and the PC restarts.

## 2. What it does

- **Three profiles:** Tiny, Lite (default) and Standard.
- **Actions:** 1114 actions in `main.yml` and 25 task files ([full list](docs/reference/ACTIONS.md)).
- **Services:** sets or removes 182 services ([table](docs/reference/SERVICES.md)).
- **Apps:** removes packages by name pattern, plus OneDrive and Edge on every profile.
- **Privacy:** turns off telemetry, advertising ID, suggestions, location, activity history and Copilot.
- **Latency (Tiny, Lite):** 0.5 ms timer program, scheduler, power, graphics and network settings.
- **Disk:** disables reserved storage, cleans up, compresses system files on Tiny and Lite.
- **Toolkit:** copies manual tools and revert scripts to the Desktop.

| | **Tiny** | **Lite** (default) | **Standard** |
| --- | --- | --- | --- |
| Intent | Dedicated gaming box | Daily driver | Clean Windows |
| Defender | removed | your choice | your choice |
| Store and Xbox | removed | your choice | your choice |
| Windows Update | removed permanently | notify, deferred | Windows default |
| Anti-cheat games (Valorant, FACEIT) | not supported | with Keep Defender | with Keep Defender |
| 0.5 ms timer | yes | yes | no |
| Virtualization-based security | off | Windows default | Windows default |
| Paging file | none | Windows managed | Windows managed |
| Recovery environment | removed | kept | kept |
| Compression | CompactOS + LZX | CompactOS | none |

Every row: [profile comparison](docs/reference/PROFILE_COMPARISON.md). Tiny is the extreme tier and is not supported.

## 3. What it never does

- It never removes App Installer (winget).
- It never installs AtomToolBox. A shortcut to its GitHub page is placed on the Desktop.
- It never turns off virtualization-based security, Memory Integrity, the hypervisor or CPU mitigations on Lite or Standard.
- It never uses its own kernel driver (`UseKernelDriver` is `false`).
- It never creates a backup of your files before it deletes them.

## 4. Options

| Option | Default | Effect |
|---|---|---|
| Profile: Tiny, Lite, Standard | Lite | How much is removed and changed |
| Browser: None, Brave, Firefox, Chrome | Brave | Installs the browser silently. Edge is removed in every case |
| Keep Bluetooth | Unticked | Unticked turns Bluetooth off on Tiny and Lite |
| Keep Printing | Unticked | Unticked turns printing and scanning off on Tiny and Lite |
| Keep Windows Search | Unticked | Unticked turns search off on Tiny and Lite. Ticked turns on the services Start search needs. Standard always keeps search |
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

Upgrading from 0.0.9: see [01 §4.6](docs/01_PRODUCT.md#46-upgrading-from-009).

## 6. Caveats

These apply to **every profile** unless stated otherwise.

| Warning | Detail |
| --- | --- |
| **OneDrive files are deleted** | The `OneDrive` folder in every user profile under `C:\Users` is deleted permanently, without the Recycle Bin. Anything not uploaded is lost. If OneDrive backup moved Desktop, Documents or Pictures into that folder, those go too. Copy your files elsewhere first |
| **Restore points are deleted** | All shadow copies and restore points are removed |
| **Old Windows and caches are deleted** | `Windows.old`, installer package cache (repair or uninstall of some runtimes and developer tools may fail), event logs, temporary files and update caches |
| **Apps are removed by name pattern** | Includes installed apps whose package name matches, for example Spotify, Disney, Teams, Terminal, and anything containing `Widget` or `Copilot`. On Tiny and Lite with Search unticked, also anything containing `AI.` (this includes OpenAI apps) |
| **Pinned items and shortcuts are cleared** | Taskbar pins, jump lists, recent items, and a list of Start menu shortcuts including Office |
| **Microsoft Edge is removed** | Even if you choose no other browser |
| **System identity is changed** | Registered owner and manufacturer become "Project Atom" and drive C: is renamed |
| **Tiny is destructive** | No Defender, Store, paging file or recovery environment, and Windows Update is removed permanently. Windows component files are deleted. Going back needs a Windows reinstall |
| **Security is reduced** | Elevation prompts are silent on Tiny and Lite. Tiny also turns off CPU mitigations and virtualization-based security. Removing Defender cannot be undone by the playbook |

- There is no full uninstall. Some changes have [revert scripts](docs/01_PRODUCT.md#72-revert-scripts).
- Upgrades from 0.0.9 and anti-cheat games are not verified. See [VERIFICATION](docs/releases/0.1.0/VERIFICATION.md).
- The cleanup script does not wait for several programs it starts. See [02 §4.1](docs/02_ARCHITECTURE_AND_CORE.md#41-cleanupps1).

## 7. Build and layout

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File tools\build_apbx.ps1
```

The build runs the check first and replaces an existing package of the same version. See [03](docs/03_BUILD_AND_OPERATIONS.md).

| Path | Contents |
|---|---|
| `playbook.conf` | Version, supported builds, requirements, wizard pages |
| `Configuration\` | `main.yml` and the task files |
| `Executables\` | PowerShell and batch scripts used by the actions |
| `PostInstall\` | Toolkit copied to the Desktop |
| `Images\` | Wizard icons and wallpaper |
| `tools\` | Check, build and measurement scripts |
| `docs\` | Documentation |

## 8. Release files

| File | Size | SHA-256 |
|---|---|---|
| `AtomPlayBookv0.1.0.apbx` | Not recorded: rebuild pending | Not recorded: rebuild pending |

The package built on 2026-12-01 22:54 is older than this source: it lacks the Keep Search fix and still holds the AtomToolBox installer. Build again, then record size and SHA-256 here and in [VERIFICATION](docs/releases/0.1.0/VERIFICATION.md).

## 9. Troubleshooting

| Problem | Fix |
|---|---|
| The wizard refuses to start | Meet the requirements in §5 |
| No browser after installation | Check `BrowserInstall` under `HKLM\SOFTWARE\Project Atom`, then run an installer from `PostInstall\4 Essentials\Browsers Installers` |
| Network icon or Wi-Fi does not work | Run `Fix Network Icon (Enable Network Services).bat` or `Fix WiFi.bat` in `PostInstall\3 Reverts` |
| VPN, folder sharing or notifications are missing | Run `restore-lean-services.bat` |
| Crashes on Tiny when memory is full | Run the paging file script in `PostInstall\0 Start` |
| An anti-cheat game does not start | Not possible on Tiny. On Lite or Standard check Keep Defender and the BIOS settings |

[Issues](https://github.com/osama5alifa/AtomPlaybook/issues)

Not affiliated with Microsoft or Ameliorated LLC. Windows is a trademark of Microsoft Corporation. Credits: [AME Wizard](https://ameliorated.io), [7-Zip](https://7-zip.org/) and AtomToolBox.
