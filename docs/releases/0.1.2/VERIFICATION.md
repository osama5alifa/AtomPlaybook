# Atom Playbook 0.1.2: verification

| Item | Value |
|---|---|
| File | `AtomPlayBookv0.1.2.apbx` (repository root, ignored by git) |
| Size | 107,826,517 bytes (102.8 MB) |
| SHA-256 | `9df34ba3276caad9462528f1543405a6429e6372108c0d35f3d54522d45938de` |
| Built | 2026-12-22, with `tools\build_apbx.ps1` from a clean copy of the source |
| Signed | no |
| Antivirus scan | not run |

**This build was not run on a live Windows.** Every result below comes from reading, scripts on made-up files, or read-only queries. The meaning of the evidence words is in the [audit report](AUDIT_REPORT.md).

## Passed

Run on 2026-12-22, on Windows 10 22H2.

### The source

| Check | Evidence | Result |
|---|---|---|
| `tools\check-options.ps1` | static check | 3 inline PowerShell steps, 0 broken. 13 option names, 1464 script files: 0 errors, 0 warnings |
| All `.ps1` files parse in Windows PowerShell 5.1 | static check | 0 errors |
| Every wizard combination on every supported build: new install, second run, upgrade from `0.1.0` and `0.1.1`, change of profile | static check | 384 combinations, 9 builds, 11,232 start and end states, 6,394,896 values. Differences: [audit report](AUDIT_REPORT.md), section 7.1 |
| `tools\simulate.js --conflicts` | static check | 14 values written twice with different data, all intended |
| `tools\simulate.js --repeats` | static check | 1, intended |
| Services that stay on and need one that is off | static check, real Windows 10 | Only side functions that are Manual |
| Plan in the report against the simulator, 12 combinations | unit tested | 3982 values compared, 0 different |
| Shared functions: log, user names, laptop decision, path check, hosts file, time limits, links | unit tested | 0 failed |
| `CLEANUP.ps1` on a made-up Windows folder, every outside command replaced by a recorder | unit tested | Right commands and folders for Standard, Lite, Tiny and `-Temp`. No `DISM` on Tiny. A `TEMP` with another name is left alone |
| `Remove-OneDrive.ps1` on made-up users | unit tested | 0 failed |
| `Remove-Edge.ps1` on made-up folders | unit tested | 0 failed |
| `Trim-ComponentStore.ps1` on a made-up store | unit tested | Only allowed files deleted |
| `Trim-ComponentStore.ps1 -Analyze` on a real Windows 10, deletes nothing | static check | 15,219 files, 513 MB, and 157 MB in the backup folder |
| `Set-DevicePower.ps1` with a made-up `powercfg` and network cards, desktop and laptop, cable and Wi-Fi | unit tested | Old values back on Standard, links and timeouts unchanged on a laptop, driver values back after `0.1.1`, own later values stay, core parking left alone on three Ryzen X3D names |
| `Clean-Servicing.ps1` with made-up servicing commands | unit tested | Right order, nothing runs on a trimmed store |
| `WALLPAPER-APPLY.ps1` on made-up pictures | unit tested | 0 failed |
| `Restore-Defaults.ps1` on scratch registry keys | unit tested | 0 failed |
| Services that you turn off yourself, over four runs, on scratch registry keys | unit tested | They stay off |
| First step in a PowerShell that is restricted or refuses scripts | unit tested | It returns an error code, and AME Wizard stops there (code read only) |
| Service restore script in the toolkit on scratch registry keys | unit tested | Oldest backup used, missing services skipped |
| Independent reviews of every profile, upgrades, start of Windows and failures | code read only, unit tested | Findings and results: [audit report](AUDIT_REPORT.md), sections 5.1 and 7.5 |

### The finished file

| Check | Evidence | Result |
|---|---|---|
| Integrity check of the archive | static check | Passed. Opens with the password `malte`, refuses another one |
| Extracted and compared with the source, byte by byte | static check | 1255 files, 0 different. `playbook.conf` is at the top level, version `0.1.2` |
| Unwanted files | static check | No `.git`, logs, backups, test files or keys. The only personal name is the GitHub address in `playbook.conf` |
| `check-options.ps1` on the extracted copy | static check | 3 inline steps, 0 broken. 13 option names, 1223 script files (`tools` is not in the file): 0 errors, 0 warnings |
| All `.ps1` files of the extracted copy parse | static check | 25 files, 0 errors |
| Pictures | static check | `playbook.png` 256 x 256, three browser icons 128 x 128, wallpaper 2560 x 1440: all open |
| `simulate.js` on the extracted copy and on the source | static check | Same result for 4 choices on 3 builds |

## Not verified

- A full installation in AME Wizard, on any profile or Windows version.
- The first start after Tiny, and starts after later restarts.
- Upgrades from 0.0.9, 0.1.0 and 0.1.1, and a second run, on a real PC.
- Games with anti-cheat, sleep on laptops, Windows Hello, printing, Bluetooth and search after the installation.
- Reports of other people that led to a change, for example the Settings page on Windows 10 and the Game Bar window. They were not reproduced.
- Any gain in disk space, memory, frame rate or latency.
- The scripts of the toolkit. They were read, not run.
