# Atom Playbook 0.1.1: full changes

Replaces `0.1.0`.

## 1. Search on Windows 11

The Windows 11 search window is drawn by the WebView2 runtime. The Edge updater uninstall in `17-edge.yml` can remove it or its registration. Not tested on a live system.

- `31-search.yml`: writes `HKLM\SOFTWARE\Project Atom` : `KeepSearch` = 1. `main.yml` recreates that key at the start of every run, so the value never carries over.
- `17-edge.yml`: new step after the folder deletion. On build 22000 and later with `KeepSearch` = 1, it checks `EdgeWebView\Application\*\msedgewebview2.exe` and the `pv` value of client `{F3017226-FE2A-4295-8BDF-00C3A9A7E4C5}`. If either is missing, it downloads Microsoft's standalone runtime (fwlink 2124701, ARM64 2099616), installs it silently, then deletes `edgeupdate`, `edgeupdatem`, `MicrosoftEdgeElevationService`, the EdgeUpdate tasks and folders. Result in `WebView2`: `kept`, `reinstalled`, `install failed` or `download failed`.
- `17-edge.yml`: the deny rule skips `EdgeCore` in that case, because a reinstalled runtime keeps hardlinks there.
- Edge removal is unchanged otherwise: browser folders, packages, shortcuts, handlers, policies, hosts entries and the placeholder file.

## 2. Report

- `70-final.yml`: `C:\AtomOS-Report.txt` adds `Search kept` (with `WSearch` start type and the `SearchHost.exe` block) and `WebView2` (version and result).

## 3. Version

- `playbook.conf`: `Version` 0.1.1, `UpgradableFrom` changed from `0.0.9` to `any`, so 0.0.9 and 0.1.0 can both upgrade.
- `Configuration\main.yml`: title `AtomOS v0.1.1`.
