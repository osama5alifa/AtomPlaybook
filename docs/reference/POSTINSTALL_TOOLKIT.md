# Atom Playbook: post-install toolkit

Applies to version `0.1.0`.

## 1. How the toolkit is used

`60-postinstall` copies the `PostInstall` folder to the Desktop. An existing folder is merged, not replaced.

The playbook runs only two things from it: the timer program (Tiny, Lite) and, if winget fails, a browser installer. Everything else waits for you.

Several items are third-party programs. Read a script before you run it.

The file names were checked on 2026-12-01. The effects of third-party programs are **not verified**.

## 2. `0 Start`

| Item | What it does |
| --- | --- |
| `1 Disable UAC.reg` | Turns User Account Control off completely |
| `2 Restore Point.lnk` | Opens System Protection |
| `3 Uninstall Useless Apps.lnk` | Opens the installed apps list |
| `4 AutoDeleteTemp.bat` | Deletes temporary files, browser and Discord caches and logs |
| `5 Disable Windows Hibernation.bat` | Turns off hibernation, Fast Startup and hybrid sleep |
| `6 Disable Windows Reserved Storage.bat` | Turns off reserved storage |
| `7 Disable Paging File - DONT USE.bat` | Removes the paging file. Asks first. Can cause crashes |
| `10 Enable Paging File - USE IF YOU ARE FACING WEIRD CRASHES.bat` | Creates a 4 to 16 GB paging file and restarts at once |

## 3. `1 Tweaks`

| Folder or item | What it does |
| --- | --- |
| `0 SHORTCUTS TO SETTINGS` | Shortcuts to common Windows settings |
| `1 Regs\BCDEditAdvanced.bat` | Hypervisor off, page combining off, high performance plan, boot timer settings, AMD low power state off |
| `1 Regs` registry files | Game scheduling priority, print priority, port thread priority, system responsiveness, fullscreen optimisations and Game Bar off, driver searching off, hibernation off |
| `2 GPU\Amd` | AMD optimiser script (also disables the AMD External Events service, which FreeSync may need), low power state and tessellation settings, MoreClockTool, MorePowerTool, RadeonMod, Radeon Software Slimmer |
| `2 GPU\Intel` | Intel graphics registry script (turns off GPU timeout recovery) and reference pictures |
| `2 GPU\Nvidia` | NVCleanstall, Profile Inspector with a profile, display container on and off scripts, context menu scripts, maximum performance state script, optimiser that stops NVIDIA background and telemetry services |
| `2 GPU\RunME.reg` | Graphics scheduler values, GPU energy driver off |
| `3 remove edge` | `Remove-EdgeWeb.exe`, `Remove-NoTerm.exe` |
| `4 windows-defender-remover-main` | Third-party Defender and security component remover |
| `5 Processes` | Scripts that restrict app permissions, Office telemetry and tasks, and one that disables many services including Windows Update, printing and search |
| `6 Compact\Compact.cmd` | LZX compression of Windows and program folders |
| `7 Others` | Alt-Tab style, large system cache, lock screen, Quick Access, run with priority menu, shortcut text, volume flyout |

Scripts in this folder can undo the playbook's safety limits. For example `BCDEditAdvanced.bat` turns the hypervisor off on any profile, which anti-cheat games may require.

## 4. `2 Tools`

| File | Tool |
| --- | --- |
| `0 7z2501-x64.exe` | 7-Zip installer |
| `1 WinUtil.lnk` | Shortcut that downloads and runs an online script as administrator |
| `2 WinaeroTweaker.exe` | Winaero Tweaker |
| `3 OOSU10.exe` | O&O ShutUp10 |
| `4 WPD.exe` | WPD |
| `5 DeviceCleanup.exe` | Device Cleanup |
| `6 MSI Utility V3.exe` | MSI Utility |
| `7 UnparkCpu.exe` | Unpark CPU |
| `8 PowerSettingsExplorer.exe` | Power Settings Explorer |
| `9 Autoruns.zip` | Autoruns |
| `10 procexp.exe` | Process Explorer |
| `11 StartAllBack_3.9.20_setup.exe` | StartAllBack installer |

## 5. `3 Reverts`

What each script restores is in [01 §7](../01_PRODUCT.md#7-reports-state-and-undo).

## 6. `4 Essentials`, `Advanced` and the AtomToolBox shortcut

| Item | What it is |
| --- | --- |
| `4 Essentials\Browsers Installers` | Browser installers. `Brave.exe` and `Google Chrome.exe` are the winget fallback |
| `Advanced\PowerPlans` | Power plan files (`.pow`) and a script to import them by double-click |
| `Advanced\TimerResolution` | Global timer registry file, timer program, sleep measuring tool, benchmark script, notes and a latency checker |
| `AtomToolBox (GitHub).url` | Internet shortcut to https://github.com/osama5alifa/AtomToolBox. The playbook does not install AtomToolBox |
