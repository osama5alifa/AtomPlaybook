# Atom Playbook 0.1.0: verification

| Item | Value |
|---|---|
| File | `AtomPlayBookv0.1.0.apbx` (repository root, ignored by git) |
| Size | Not recorded: rebuild pending |
| SHA-256 | Not recorded: rebuild pending |
| Built | Rebuild pending |
| Signed | no |
| Antivirus scan | not run |

The package built on 2026-12-01 22:54 (135093290 bytes, SHA-256 `20c8c484df074db463ab7bae455ca86d8698cdab1654e444466f61db6ebfa780`) is older than the source. It lacks the Keep Search fix and still holds the AtomToolBox installer. Replace this table and the checks below after the next build.

## Passed

Run on 2026-12-02 against the 22:54 package, which matched the source of that time.

| Check | Result |
|---|---|
| `7z t` on the package | Everything is Ok: 246 files, 157482709 bytes unpacked |
| Compare the unpacked package with the working tree (`playbook.conf`, `Configuration`, `Executables`, `Images`, `PostInstall`; line endings ignored) | All files same, no file missing |
| `tools\check-options.ps1 -Root` on the unpacked package | 13 option names, 215 script files: 0 errors, 2 warnings (third-party `.reg` headers) |
| Service tables against virtual machine reports (below) | Tiny 136 of 139 comparable services match, Lite 135 of 139, Standard 137 of 139 |

### Virtual machine runs

Reports supplied by the owner, from one Windows 10 build 19045 virtual machine with 2 GB of RAM. The package used is taken to be this file: the Lite report shows the Lite service states of this source.

| | Stock | Standard, all kept | Lite, all removed | Tiny |
|---|---|---|---|---|
| Minutes after boot | 4 | 26 | 15 | 4 |
| RAM in use, without the report script | 1218 MB | 819 MB | 589 MB | 834 MB |
| RAM committed | 1622 MB | 1227 MB | 745 MB | 732 MB |
| Processes, without the report script | 90 | 58 | 46 | 44 |
| `svchost` processes | 23 | 18 | 15 | 14 |
| Services enabled, disabled | 250, 10 | 177, 79 | 142, 109 | 132, 116 |

- The report script asks for 10 minutes after boot. Stock and Tiny were read after 4, so their RAM figures are not comparable. Tiny using more RAM than Lite is probably warm-up (no memory compression on Tiny).
- The stock machine still had OneDrive, the Edge updater and update activity running.
- The profiles used different options. Lite had Defender, Store, search, Bluetooth and printing removed; Standard kept them. The two are not a like-for-like comparison.

Differences between the service tables and the machine:

| Service | Table | Machine |
|---|---|---|
| `BITS` on Tiny and Standard | Manual | Automatic |
| `BITS` on Lite | unchanged | Manual (stock: Automatic) |
| `StateRepository` on Tiny and Lite | unchanged | Automatic (stock run: Manual) |
| `WMPNetworkSvc` | Disabled | Absent (deleted with Media Player) |

The cause of the `BITS` differences was not found.

## Not verified

- Keep Windows Search on a live system: search with Search ticked on Tiny and Lite, and on Standard. The first fix (2026-12-02) failed in an owner test. The second fix (2026-12-08) is based on the code only. The Windows 11 WebView2 fix is in 0.1.1.
- Tiny RAM and process figures at 10 minutes or more after boot.
- Upgrade from 0.0.9.
- Anti-cheat games on real hardware.
- Browser fallback installers.
- Windows 11 builds.
- Long file paths, Windows default shutdown timeouts and input queues, and the Modern Standby change on Lite.
