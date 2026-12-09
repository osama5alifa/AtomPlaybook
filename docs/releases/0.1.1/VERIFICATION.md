# Atom Playbook 0.1.1: verification

| Item | Value |
|---|---|
| File | `AtomPlayBookv0.1.1.apbx` (repository root, ignored by git) |
| Size | Not recorded: build pending |
| SHA-256 | Not recorded: build pending |
| Built | Build pending (the owner builds it) |
| Signed | no |
| Antivirus scan | not run |

## Passed

Run on 2026-12-09 against the source.

| Check | Result |
|---|---|
| `tools\check-options.ps1` | 13 option names, 218 script files: 0 errors, 2 warnings (third-party `.reg` headers) |
| PowerShell parser on the new `17-edge` step and the `70-final` report | 0 errors |
| `fsutil hardlink list` on `EdgeWebView\...\msedgewebview2.exe` (build PC, Edge 151) | Same file as `EdgeCore\151.0.4129.86\msedgewebview2.exe`: deleting `EdgeCore` leaves WebView2 |

## Not verified

- Keep Windows Search on Windows 11 on a live system: search for an app, a setting and a file. Check `C:\AtomOS-Report.txt` lines `Search kept` and `WebView2`.
- Whether the Edge updater uninstall removes WebView2 on a fresh Windows 11 install, and the reinstall path.
- Keep Windows Search on Windows 10 and on Tiny, Lite and Standard.
- Upgrade from 0.0.9 or 0.1.0 with `UpgradableFrom` = `any` in AME Wizard.
- Everything listed as not verified for [0.1.0](../0.1.0/VERIFICATION.md).
