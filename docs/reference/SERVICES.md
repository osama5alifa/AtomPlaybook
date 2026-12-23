# Atom Playbook: every service

Applies to version `0.1.2`.

## 1. How to read the table

| Value | Meaning |
| --- | --- |
| Disabled, Manual, Automatic | Startup type the playbook leaves behind |
| Removed | The service entry is deleted |
| unchanged | The playbook does not touch it |
| ... if ... | Depends on a wizard choice. Otherwise unchanged |
| A (B if ...) | A, or B when the choice is made |

A service that does not exist on your build is skipped. Windows ignores capitals in service names.
The table lists **152 services**. `unchanged` means the Windows start type, also after an upgrade: `Restore-Defaults.ps1` puts back what an earlier version changed.

The table is written by `tools\make-reference.js` from the task files, for build 26100 and every combination of wizard choices.
The start type from before the installation is in `C:\Windows\Atom\Backup` ([01 §7.2](../01_PRODUCT.md#72-revert-scripts)).

## 2. Services

| Service | Purpose | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| `AarSvc` | Voice activation | Disabled | unchanged | unchanged |
| `AJRouter` | AllJoyn router | Disabled | unchanged | unchanged |
| `AppXSvc` | App deployment | Manual | Manual | Manual if Store removed |
| `autotimesvc` | Cellular time | Disabled | unchanged | unchanged |
| `AxInstSV` | ActiveX installer | Disabled | unchanged | unchanged |
| `BcastDVRUserService` | Game recording and broadcast | Disabled | Disabled if Store removed | Disabled if Store removed |
| `BITS` | Background file transfer | Manual | unchanged | unchanged |
| `BluetoothUserService` | Bluetooth per user | Disabled if Bluetooth unticked | Disabled if Bluetooth unticked | unchanged |
| `BTAGService` | Bluetooth audio gateway | Disabled if Bluetooth unticked | Disabled if Bluetooth unticked | unchanged |
| `BthA2dp` | Bluetooth stereo audio driver | Disabled if Bluetooth unticked | Disabled if Bluetooth unticked | unchanged |
| `BthAvctpSvc` | Bluetooth audio and video control | Disabled if Bluetooth unticked | Disabled if Bluetooth unticked | unchanged |
| `BthEnum` | Bluetooth enumerator driver | Disabled if Bluetooth unticked | Disabled if Bluetooth unticked | unchanged |
| `BthHFEnum` | Bluetooth hands-free driver | Disabled if Bluetooth unticked | Disabled if Bluetooth unticked | unchanged |
| `BthLEEnum` | Bluetooth low energy driver | Disabled if Bluetooth unticked | Disabled if Bluetooth unticked | unchanged |
| `BthMini` | Bluetooth radio driver | Disabled if Bluetooth unticked | Disabled if Bluetooth unticked | unchanged |
| `BTHMODEM` | Bluetooth modem driver | Disabled if Bluetooth unticked | Disabled if Bluetooth unticked | unchanged |
| `bthserv` | Bluetooth support | Disabled if Bluetooth unticked | Disabled if Bluetooth unticked | unchanged |
| `cbdhsvc` | Clipboard history and sync | Disabled | Disabled | unchanged |
| `CDPSvc` | Connected devices (nearby share, phone) | Disabled (Automatic if Search ticked) | Disabled (Automatic if Search ticked) | Automatic |
| `CDPUserSvc` | Connected devices per user | Disabled (Automatic if Search ticked) | Disabled (Automatic if Search ticked) | Automatic |
| `ClipSVC` | Store client licenses | Manual | Manual if Store removed | Manual if Store removed |
| `CloudBackupRestoreSvc` | Cloud backup and restore | Disabled | unchanged | unchanged |
| `cloudidsvc` | Cloud identity | Disabled | unchanged | unchanged |
| `defragsvc` | Drive optimisation | Disabled | unchanged | unchanged |
| `DevicesFlowUserSvc` | Device pairing flows | Disabled if Bluetooth unticked | unchanged | unchanged |
| `diagnosticshub.standardcollector.service` | Diagnostics data collector | Disabled | unchanged | unchanged |
| `diagsvc` | Diagnostic execution | Disabled | unchanged | unchanged |
| `DiagTrack` | Connected user experiences and telemetry | Disabled | Disabled | Disabled |
| `DisplayEnhancementService` | Brightness and display enhancement | Disabled | unchanged | unchanged |
| `dmwappushservice` | Push message routing for diagnostics | Disabled | Disabled | Disabled |
| `DoSvc` | Delivery Optimization | Disabled | unchanged | unchanged |
| `DPS` | Diagnostic policy | Disabled | Disabled | unchanged |
| `DsmSvc` | Device setup manager | Disabled if Printing unticked and Bluetooth unticked | unchanged | unchanged |
| `DsSvc` | Data sharing | Disabled | unchanged | unchanged |
| `DusmSvc` | Data usage | Disabled | unchanged | unchanged |
| `embeddedmode` | Embedded mode | Disabled | unchanged | unchanged |
| `FontCache` | Font cache | Manual | Manual | unchanged |
| `icssvc` | Mobile hotspot | Disabled | unchanged | unchanged |
| `InstallService` | Store install service | Disabled | Disabled if Store removed | Disabled if Store removed |
| `InventorySvc` | Inventory and compatibility | Disabled | unchanged | unchanged |
| `IpxlatCfgSvc` | IP translation | Disabled | unchanged | unchanged |
| `KtmRm` | Distributed transaction manager | Disabled | unchanged | unchanged |
| `LanmanServer` | Sharing this PC's files and printers | Disabled | Disabled | unchanged |
| `lfsvc` | Location | Disabled | unchanged | unchanged |
| `lmhosts` | NetBIOS helper | Disabled | Disabled | unchanged |
| `MapsBroker` | Downloaded maps | Disabled | Disabled | unchanged |
| `McpManagementService` | Universal print management | Disabled if Printing unticked | Disabled if Printing unticked | unchanged |
| `MDCoreSvc` | Defender core service | Removed | Removed if Defender removed | Removed if Defender removed |
| `MessagingService` | Text messaging | Disabled | unchanged | unchanged |
| `Microsoft_Bluetooth_AvrcpTransport` | Bluetooth remote control transport | Disabled if Bluetooth unticked | Disabled if Bluetooth unticked | unchanged |
| `MicrosoftEdgeElevationService` | Edge elevation | Removed | Removed | Removed |
| `MixedRealityOpenXRSvc` | Mixed reality OpenXR | Disabled | unchanged | unchanged |
| `MSDTC` | Distributed transaction coordinator | Disabled | unchanged | unchanged |
| `MSiSCSI` | iSCSI initiator | Disabled | unchanged | unchanged |
| `Ndu` | Network data usage driver | Disabled | Disabled | unchanged |
| `OneSyncSvc` | Account data sync | Disabled | Disabled | unchanged |
| `p2pimsvc` | Peer identity | Disabled | unchanged | unchanged |
| `p2psvc` | Peer grouping | Disabled | unchanged | unchanged |
| `P9RdrService` | Plan 9 file redirector (WSL) | Disabled | unchanged | unchanged |
| `PcaSvc` | Program compatibility assistant | Disabled | Disabled | unchanged |
| `PeerDistSvc` | BranchCache | Disabled | unchanged | unchanged |
| `PenService` | Pen service | Disabled | unchanged | unchanged |
| `perceptionsimulation` | Perception simulation | Disabled | unchanged | unchanged |
| `PhoneSvc` | Phone service | Disabled | unchanged | unchanged |
| `PimIndexMaintenanceSvc` | Contact data indexing | Disabled (Manual if Search ticked) | Disabled (Manual if Search ticked) | Manual |
| `pla` | Performance logs and alerts | Disabled | unchanged | unchanged |
| `PNRPsvc` | Peer name resolution | Disabled | unchanged | unchanged |
| `PrintDeviceConfigurationService` | Printer configuration | Disabled if Printing unticked | Disabled if Printing unticked | unchanged |
| `PrintNotify` | Printer notifications | Disabled if Printing unticked | Disabled if Printing unticked | unchanged |
| `PrintScanBrokerService` | Print and scan broker | Disabled if Printing unticked | Disabled if Printing unticked | unchanged |
| `printworkflowusersvc` | Print workflow | Disabled if Printing unticked | Disabled if Printing unticked | unchanged |
| `RasAcd` | Remote access auto dial driver | Disabled | unchanged | unchanged |
| `RasAuto` | Remote access auto connection | Disabled | unchanged | unchanged |
| `RasMan` | VPN and dial-up connections | Disabled | unchanged | unchanged |
| `RetailDemo` | Retail demo | Disabled | Disabled | Disabled |
| `RFCOMM` | Bluetooth serial protocol | Disabled if Bluetooth unticked | Disabled if Bluetooth unticked | unchanged |
| `RmSvc` | Radio and airplane mode | Disabled if Bluetooth unticked | unchanged | unchanged |
| `SCardSvr` | Smart card | Disabled | unchanged | unchanged |
| `ScDeviceEnum` | Smart card device enumeration | Disabled | unchanged | unchanged |
| `scfilter` | Smart card filter driver | Disabled | unchanged | unchanged |
| `SCPolicySvc` | Smart card removal policy | Disabled | unchanged | unchanged |
| `SecurityHealthService` | Windows Security health | Removed | Removed if Defender removed | Removed if Defender removed |
| `sedsvc` | Windows remediation (update repair) | Removed | unchanged | unchanged |
| `SEMgrSvc` | Payments and NFC | Disabled | unchanged | unchanged |
| `Sense` | Defender advanced threat protection | Removed | Removed if Defender removed | Removed if Defender removed |
| `SensorDataService` | Sensor data | Disabled | unchanged | unchanged |
| `SensorService` | Sensor service | Disabled | unchanged | unchanged |
| `SensrSvc` | Sensor monitoring | Disabled | unchanged | unchanged |
| `SessionEnv` | Remote Desktop configuration | Disabled | unchanged | unchanged |
| `SgrmBroker` | System guard runtime monitor | Removed | Removed if Defender removed | Removed if Defender removed |
| `SharedAccess` | Internet connection sharing | Disabled | unchanged | unchanged |
| `SharedRealitySvc` | Spatial data sharing | Disabled | unchanged | unchanged |
| `ShellHWDetection` | AutoPlay hardware detection | Manual | Manual | unchanged |
| `SmsRouter` | SMS router | Disabled | unchanged | unchanged |
| `SpatialGraphFilter` | Spatial mapping | Disabled | unchanged | unchanged |
| `spectrum` | Windows perception | Disabled | unchanged | unchanged |
| `Spooler` | Print spooler | Disabled if Printing unticked | Disabled if Printing unticked | unchanged |
| `SSDPSRV` | Network device discovery | Disabled | unchanged | unchanged |
| `SstpSvc` | SSTP VPN | Disabled | unchanged | unchanged |
| `stisvc` | Scanners and cameras (image acquisition) | Disabled if Printing unticked | Disabled if Printing unticked | unchanged |
| `svsvc` | Spot verifier | Disabled | unchanged | unchanged |
| `SysMain` | Prefetching and memory optimisation | Disabled | unchanged | unchanged |
| `TapiSrv` | Telephony | Disabled | unchanged | unchanged |
| `terminpt` | Remote Desktop input driver | Disabled | unchanged | unchanged |
| `TermService` | Remote Desktop | Disabled | unchanged | unchanged |
| `Themes` | Visual themes | Manual | unchanged | unchanged |
| `TokenBroker` | Microsoft account sign-in for apps | Disabled (Manual if Search ticked) | Manual if Search ticked | Manual |
| `TrkWks` | Distributed link tracking | Disabled | Disabled | unchanged |
| `TroubleshootingSvc` | Recommended troubleshooting | Disabled | unchanged | unchanged |
| `TsUsbGD` | Remote Desktop USB driver | Disabled | unchanged | unchanged |
| `uhssvc` | Update health tools | Removed | unchanged | unchanged |
| `UmRdpService` | Remote Desktop port redirector | Disabled | unchanged | unchanged |
| `UnistoreSvc` | User data storage | Disabled (Manual if Search ticked) | Disabled (Manual if Search ticked) | Manual |
| `usbprint` | USB printer driver | Disabled if Printing unticked | Disabled if Printing unticked | unchanged |
| `UserDataSvc` | User data access | Disabled (Manual if Search ticked) | Disabled (Manual if Search ticked) | Manual |
| `UsoSvc` | Update orchestrator | Removed | unchanged | unchanged |
| `VacSvc` | Mixed reality audio | Disabled | unchanged | unchanged |
| `VSS` | Volume Shadow Copy (restore points, backups) | Disabled | unchanged | unchanged |
| `W32Time` | Time synchronisation | Disabled | unchanged | unchanged |
| `WaaSMedicSvc` | Windows Update repair | Removed | unchanged | unchanged |
| `WalletService` | Wallet | Disabled | unchanged | unchanged |
| `WarpJITSvc` | Software graphics compiler | Disabled | unchanged | unchanged |
| `wbengine` | Block level backup | Disabled | unchanged | unchanged |
| `WbioSrvc` | Windows biometrics | Disabled | unchanged | unchanged |
| `WdBoot` | Defender boot driver | Removed | Removed if Defender removed | Removed if Defender removed |
| `WdFilter` | Defender file filter driver | Removed | Removed if Defender removed | Removed if Defender removed |
| `WdiServiceHost` | Diagnostic service host | Disabled | unchanged | unchanged |
| `WdiSystemHost` | Diagnostic system host | Disabled | unchanged | unchanged |
| `WdNisDrv` | Defender network inspection driver | Removed | Removed if Defender removed | Removed if Defender removed |
| `WdNisSvc` | Defender network inspection | Removed | Removed if Defender removed | Removed if Defender removed |
| `webthreatdefsvc` | Web threat defense | Removed | Removed if Defender removed | Removed if Defender removed |
| `webthreatdefusersvc` | Web threat defense (user) | Disabled | Disabled | Disabled if Defender removed |
| `Wecsvc` | Event collector | Disabled | unchanged | unchanged |
| `WEPHOSTSVC` | Encryption provider host | Disabled | unchanged | unchanged |
| `wercplsupport` | Problem reports control panel | Disabled | unchanged | unchanged |
| `WerSvc` | Windows error reporting | Disabled | unchanged | unchanged |
| `whesvc` | Windows health and optimised experiences | Disabled | Disabled | unchanged |
| `WinDefend` | Microsoft Defender antivirus | Removed | Removed if Defender removed | Removed if Defender removed |
| `wisvc` | Windows Insider service | Disabled | unchanged | unchanged |
| `wmiApSrv` | WMI performance adapter | Disabled | unchanged | unchanged |
| `WMPNetworkSvc` | Media Player network sharing | Disabled | unchanged | unchanged |
| `WpcMonSvc` | Parental controls | Disabled | unchanged | unchanged |
| `WPDBusEnum` | Portable device enumerator | Disabled | unchanged | unchanged |
| `WpnService` | Notification platform | Disabled (Automatic if Search ticked) | Disabled (Automatic if Search ticked) | Automatic |
| `WpnUserService` | Per-user notifications | Disabled (Automatic if Search ticked) | Disabled (Automatic if Search ticked) | Automatic |
| `WSAIFabricSvc` | Windows AI fabric | Disabled | Disabled | unchanged |
| `WSearch` | Windows Search indexing | Disabled (Automatic if Search ticked) | Disabled (Automatic if Search ticked) | Automatic |
| `wuauserv` | Windows Update | Removed | unchanged | unchanged |
| `XblAuthManager` | Xbox sign-in | Disabled | Disabled if Store removed | Disabled if Store removed |
| `XblGameSave` | Xbox cloud saves | Disabled | Disabled if Store removed | Disabled if Store removed |
| `XboxGipSvc` | Xbox accessory management | Disabled | Disabled if Store removed | Disabled if Store removed |
| `XboxNetApiSvc` | Xbox networking | Disabled | Disabled if Store removed | Disabled if Store removed |
