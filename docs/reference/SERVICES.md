# Atom Playbook: every service

Applies to version `0.1.1`.

## 1. How to read the table

| Value | Meaning |
| --- | --- |
| Disabled, Manual, Automatic | Startup type the playbook leaves behind |
| Removed | The service entry is deleted |
| unchanged | The playbook does not touch it |
| ... if ... | Depends on a wizard choice. Otherwise unchanged |
| A (B if ...) | A, or B when the choice is made |

A service that does not exist on your build is skipped. Windows ignores capitals in service names.
Five services appear twice in the task files with different capitals, so there are 187 spellings for 182 services.

Checked on 2026-12-01 against the `!service` actions in `Configuration\Tasks` for every combination of wizard choices.
The one difference is `SysMain` on Lite: a PowerShell action switches it back on. A virtual machine run on 2026-12-01 showed it Automatic and running on Lite.
`WMPNetworkSvc` is deleted together with Media Player, so it is absent after installation (seen in the same run).

## 2. Services

| Service | Purpose | Tiny | Lite | Standard |
| --- | --- | --- | --- | --- |
| `AarSvc` | Voice activation | Disabled | Disabled | Disabled |
| `AJRouter` | AllJoyn router | Disabled | Disabled | Disabled |
| `AppIDSvc` | Application identity | Manual | Manual | Manual |
| `AppVClient` | Application virtualization | Disabled | Disabled | Disabled |
| `AppXSvc` | App deployment | Manual | Manual if Store removed | Manual |
| `autotimesvc` | Cellular time | Disabled | Disabled | Disabled |
| `AutoTimeUpdater` | Time zone updater (not present on most builds) | Disabled | Disabled | Disabled |
| `AxInstSV` | ActiveX installer | Disabled | Disabled | Disabled |
| `BcastDVRUserService` | Game recording and broadcast | Disabled | Disabled if Store removed | Disabled if Store removed |
| `BITS` | Background file transfer | Manual | unchanged | Manual |
| `BluetoothAudioSvc` | Bluetooth audio (vendor) | Disabled if Bluetooth unticked | Disabled if Bluetooth unticked | unchanged |
| `BluetoothUserService` | Bluetooth per user | Disabled if Bluetooth unticked | Disabled if Bluetooth unticked | unchanged |
| `BTAGService` | Bluetooth audio gateway | Disabled if Bluetooth unticked | Disabled if Bluetooth unticked | unchanged |
| `BthA2dp` | Bluetooth stereo audio driver | Disabled if Bluetooth unticked | Disabled if Bluetooth unticked | unchanged |
| `BthAvctpSvc` | Bluetooth audio and video control | Disabled if Bluetooth unticked | Disabled if Bluetooth unticked | unchanged |
| `BthEnum` | Bluetooth enumerator driver | Disabled if Bluetooth unticked | Disabled if Bluetooth unticked | unchanged |
| `BthHFEnum` | Bluetooth hands-free driver | Disabled if Bluetooth unticked | Disabled if Bluetooth unticked | unchanged |
| `BthLEEnum` | Bluetooth low energy driver | Disabled if Bluetooth unticked | Disabled if Bluetooth unticked | unchanged |
| `BthMini` | Bluetooth radio driver | Disabled if Bluetooth unticked | Disabled if Bluetooth unticked | unchanged |
| `BTHMODEM` | Bluetooth modem driver | Disabled if Bluetooth unticked | Disabled if Bluetooth unticked | unchanged |
| `BthRadUsb` | Bluetooth USB radio driver | Disabled if Bluetooth unticked | Disabled if Bluetooth unticked | unchanged |
| `bthserv` | Bluetooth support | Disabled if Bluetooth unticked | Disabled if Bluetooth unticked | unchanged |
| `camsvc` | Camera and microphone permission service | Manual | Manual | Manual |
| `cbdhsvc` | Clipboard history and sync | Disabled | Disabled | Disabled |
| `CDPSvc` | Connected devices (nearby share, phone) | Disabled (Automatic if Search ticked) | Disabled (Automatic if Search ticked) | Automatic |
| `CDPUserSvc` | Connected devices per user | Disabled (Automatic if Search ticked) | Disabled (Automatic if Search ticked) | Automatic |
| `ClipSVC` | Store client licenses | Manual | Manual if Store removed | Manual |
| `CloudBackupRestoreSvc` | Cloud backup and restore | Disabled | Disabled | Disabled |
| `CloudIdSvc` | Cloud identity | Disabled | Disabled | Disabled |
| `CryptSvc` | Cryptographic services | unchanged | unchanged | Automatic |
| `defragsvc` | Drive optimisation | Disabled | Manual | Manual |
| `DevicesFlowUserSvc` | Device pairing flows | Disabled if Bluetooth unticked | Disabled if Bluetooth unticked | unchanged |
| `diagnosticshub.standardcollector.service` | Diagnostics data collector | Disabled | Disabled | Disabled |
| `diagsvc` | Diagnostic execution | Disabled | Disabled | Disabled |
| `DiagTrack` | Connected user experiences and telemetry | Disabled | Disabled | Disabled |
| `DialogBlockingService` | Dialog blocking | Disabled | Disabled | Disabled |
| `DisplayEnhancementService` | Brightness and display enhancement | Disabled | Manual | Manual |
| `dmwappushservice` | Push message routing for diagnostics | Disabled | Disabled | Disabled |
| `DoSvc` | Delivery Optimization | Disabled | unchanged | unchanged |
| `DPS` | Diagnostic policy | Disabled | Disabled | Automatic |
| `DsmSvc` | Device setup manager | Disabled if Printing unticked and Bluetooth unticked | Disabled if Printing unticked and Bluetooth unticked | unchanged |
| `Dssvc` | Data sharing | Disabled | Disabled | Disabled |
| `DusmSvc` | Data usage | Disabled | Disabled | unchanged |
| `edgeupdate` | Edge update | Removed | Removed | Removed |
| `edgeupdatem` | Edge update (machine) | Removed | Removed | Removed |
| `embeddedmode` | Embedded mode | Disabled | Disabled | Disabled |
| `EventSystem` | COM+ event system | Manual | Manual | Manual |
| `FontCache` | Font cache | Manual | Manual | Manual |
| `GraphicsPerfSvc` | Graphics performance monitor | Disabled | Disabled | Disabled |
| `icssvc` | Mobile hotspot | Disabled | Disabled | Disabled |
| `InstallService` | Store install service | Disabled | Disabled if Store removed | Manual |
| `InventorySvc` | Inventory and compatibility | Disabled | Disabled | unchanged |
| `IpxlatCfgSvc` | IP translation | Disabled | Disabled | Disabled |
| `KtmRm` | Distributed transaction manager | Disabled | Disabled | Disabled |
| `LanmanServer` | Sharing this PC's files and printers | Disabled | Disabled | Manual |
| `LanmanWorkstation` | Access to network shares | Manual | Manual | Manual |
| `lfsvc` | Location | Disabled | Disabled | Disabled |
| `LicenseManager` | Store license manager | Manual | Manual | Manual |
| `lmhosts` | NetBIOS helper | Disabled | Disabled | Disabled |
| `LPTEnum` | Parallel port printer driver | Disabled if Printing unticked | Disabled if Printing unticked | unchanged |
| `MapsBroker` | Downloaded maps | Disabled | Disabled | Disabled |
| `McpManagementService` | Universal print management | Disabled if Printing unticked | Disabled if Printing unticked | unchanged |
| `MDCoreSvc` | Defender core service | Removed | Removed if Defender removed | Removed if Defender removed |
| `MessagingService` | Text messaging | Disabled | Disabled | Disabled |
| `Microsoft_Bluetooth_AvctpTransport` | Bluetooth control transport | Disabled if Bluetooth unticked | Disabled if Bluetooth unticked | unchanged |
| `Microsoft_Bluetooth_AvrcpTransport` | Bluetooth remote control transport | Disabled if Bluetooth unticked | Disabled if Bluetooth unticked | unchanged |
| `MicrosoftEdgeElevationService` | Edge elevation | Removed | Removed | Removed |
| `MicrosoftEdgeUpdateService` | Edge update service | Removed | Removed | Removed |
| `MixedRealityOpenXRSvc` | Mixed reality OpenXR | Disabled | Disabled | Disabled |
| `MSDTC` | Distributed transaction coordinator | Disabled | Disabled | Disabled |
| `MSiSCSI` | iSCSI initiator | Disabled | Disabled | Disabled |
| `msiserver` | Windows Installer | unchanged | unchanged | Manual |
| `MsKeyboardFilter` | Keyboard filter | Disabled | Disabled | Disabled |
| `MsSecCore` | Microsoft security core driver | Removed | Removed if Defender removed | Removed if Defender removed |
| `NdisWan` | Remote access network driver | Manual | Manual | Manual |
| `Ndu` | Network data usage driver | Disabled | Disabled | unchanged |
| `NetTcpPortSharing` | TCP port sharing | Disabled | Disabled | Disabled |
| `NVDisplay.ContainerLocalSystem` | NVIDIA display container (Control Panel) | Automatic | Automatic | Automatic |
| `OneSyncSvc` | Account data sync | Disabled | Disabled | Disabled |
| `p2pimsvc` | Peer identity | Disabled | Disabled | Disabled |
| `p2psvc` | Peer grouping | Disabled | Disabled | Disabled |
| `P9RdrService` | Plan 9 file redirector (WSL) | Disabled | Manual | Disabled |
| `Parallel` | Parallel port driver | Disabled if Printing unticked | Disabled if Printing unticked | unchanged |
| `PcaSvc` | Program compatibility assistant | Disabled | Disabled | Disabled |
| `PeerDistSvc` | BranchCache | Disabled | Disabled | Disabled |
| `PenService` | Pen service | Disabled | Disabled | Disabled |
| `perceptionsimulation` | Perception simulation | Disabled | Disabled | Disabled |
| `PhoneSvc` | Phone service | Disabled | Disabled | Disabled |
| `PimIndexMaintenanceSvc` | Contact data indexing | Disabled (Manual if Search ticked) | Disabled (Manual if Search ticked) | Manual |
| `pla` | Performance logs and alerts | Disabled | Disabled | Disabled |
| `PNRPsvc` | Peer name resolution | Disabled | Disabled | Disabled |
| `PrintDeviceConfigurationService` | Printer configuration | Disabled if Printing unticked | Disabled if Printing unticked | unchanged |
| `PrintNotify` | Printer notifications | Disabled if Printing unticked | Disabled if Printing unticked | unchanged |
| `PrintScanBrokerService` | Print and scan broker | Disabled if Printing unticked | Disabled if Printing unticked | unchanged |
| `printworkflowusersvc` | Print workflow | Disabled if Printing unticked | Disabled if Printing unticked | unchanged |
| `RasAcd` | Remote access auto dial driver | Disabled | Disabled | Disabled |
| `RasAuto` | Remote access auto connection | Disabled | Disabled | Disabled |
| `RasMan` | VPN and dial-up connections | Disabled | Disabled | unchanged |
| `RetailDemo` | Retail demo | Disabled | Disabled | Disabled |
| `RFCOMM` | Bluetooth serial protocol | Disabled if Bluetooth unticked | Disabled if Bluetooth unticked | unchanged |
| `RmSvc` | Radio and airplane mode | Disabled if Bluetooth unticked | Disabled if Bluetooth unticked | unchanged |
| `SCardSvr` | Smart card | Disabled | Disabled | Disabled |
| `ScDeviceEnum` | Smart card device enumeration | Disabled | Disabled | Disabled |
| `scfilter` | Smart card filter driver | Disabled | Disabled | Disabled |
| `SCPolicySvc` | Smart card removal policy | Disabled | Disabled | Disabled |
| `SecurityHealthService` | Windows Security health | Removed | Removed if Defender removed | Removed if Defender removed |
| `sedsvc` | Windows remediation (update repair) | Removed | unchanged | unchanged |
| `Semgrsvc` | Payments and NFC | Disabled | Disabled | Disabled |
| `Sense` | Defender advanced threat protection | Removed | Removed if Defender removed | Removed if Defender removed |
| `SensorDataService` | Sensor data | Disabled | Disabled | Disabled |
| `SensorService` | Sensor service | Disabled | Disabled | Disabled |
| `SensrSvc` | Sensor monitoring | Disabled | Disabled | Disabled |
| `SessionEnv` | Remote Desktop configuration | Disabled | Disabled | Disabled |
| `SgrmAgent` | System guard agent driver | Removed | Removed if Defender removed | Removed if Defender removed |
| `SgrmBroker` | System guard runtime monitor | Removed | Removed if Defender removed | Removed if Defender removed |
| `SharedAccess` | Internet connection sharing | Disabled | Manual | Disabled |
| `SharedRealitySvc` | Spatial data sharing | Disabled | Disabled | Disabled |
| `ShellHWDetection` | AutoPlay hardware detection | Manual | Manual | Automatic |
| `SmsRouter` | SMS router | Disabled | Disabled | Disabled |
| `SpatialGraphFilter` | Spatial mapping | Disabled | Disabled | Disabled |
| `spectrum` | Windows perception | Disabled | Disabled | Disabled |
| `Spooler` | Print spooler | Disabled if Printing unticked | Disabled if Printing unticked | unchanged |
| `SSDPSRV` | Network device discovery | Disabled | Disabled | Disabled |
| `SstpSvc` | SSTP VPN | Disabled | Disabled | unchanged |
| `StateRepository` | App state repository | unchanged | unchanged | Automatic |
| `stisvc` | Scanners and cameras (image acquisition) | Disabled if Printing unticked | Disabled if Printing unticked | unchanged |
| `svsvc` | Spot verifier | Disabled | Disabled | Disabled |
| `SysMain` | Prefetching and memory optimisation | Disabled | Disabled, then switched back on by page combining | Automatic |
| `TapiSrv` | Telephony | Disabled | Disabled | Disabled |
| `Telemetry` | Vendor telemetry service | Disabled | Disabled | Disabled |
| `terminpt` | Remote Desktop input driver | Disabled | Disabled | Disabled |
| `TermService` | Remote Desktop | Disabled | Disabled | Disabled |
| `Themes` | Visual themes | Manual | Manual | Automatic |
| `TokenBroker` | Microsoft account sign-in for apps | Disabled (Manual if Search ticked) | Manual if Search ticked, else Disabled if Store removed | Manual |
| `TrkWks` | Distributed link tracking | Disabled | Disabled | Disabled |
| `TroubleshootingSvc` | Recommended troubleshooting | Disabled | Disabled | Disabled |
| `TrustedInstaller` | Windows modules installer | unchanged | unchanged | Manual |
| `TsUsbGD` | Remote Desktop USB driver | Disabled | Disabled | Disabled |
| `tzautoupdate` | Automatic time zone | Disabled | Disabled | Disabled |
| `uhssvc` | Update health tools | Removed | unchanged | unchanged |
| `UmRdpService` | Remote Desktop port redirector | Disabled | Disabled | Disabled |
| `UnistoreSvc` | User data storage | Disabled (Manual if Search ticked) | Disabled (Manual if Search ticked) | Manual |
| `usbprint` | USB printer driver | Disabled if Printing unticked | Disabled if Printing unticked | unchanged |
| `UserDataSvc` | User data access | Disabled (Manual if Search ticked) | Disabled (Manual if Search ticked) | Manual |
| `UsoSvc` | Update orchestrator | Removed | unchanged | Automatic |
| `VacSvc` | Mixed reality audio | Disabled | Disabled | Disabled |
| `VaultSvc` | Credential manager | Manual | Manual | Manual |
| `VSS` | Volume Shadow Copy (restore points, backups) | Disabled | Disabled | Manual |
| `W32Time` | Time synchronisation | Disabled | Automatic | Automatic |
| `WaaSMedicSvc` | Windows Update repair | Removed | Manual | Manual |
| `WalletService` | Wallet | Disabled | Disabled | Disabled |
| `WarpJITSvc` | Software graphics compiler | Disabled | Disabled | Disabled |
| `wbengine` | Block level backup | Disabled | Disabled | Disabled |
| `WbioSrvc` | Windows biometrics | Disabled | Manual | Manual |
| `WdBoot` | Defender boot driver | Removed | Removed if Defender removed | Removed if Defender removed |
| `WdFilter` | Defender file filter driver | Removed | Removed if Defender removed | Removed if Defender removed |
| `WdiServiceHost` | Diagnostic service host | Disabled | Disabled | Disabled |
| `WdiSystemHost` | Diagnostic system host | Disabled | Disabled | Disabled |
| `WdNisSvc` | Defender network inspection | Removed | Removed if Defender removed | Removed if Defender removed |
| `webthreatdefsvc` | Web threat defense | Removed | Removed if Defender removed | Removed if Defender removed |
| `webthreatdefusersvc` | Web threat defense (user) | Removed | Removed if Defender removed | Removed if Defender removed |
| `Wecsvc` | Event collector | Disabled | Disabled | Disabled |
| `WEPHOSTSVC` | Encryption provider host | Disabled | Disabled | Disabled |
| `wercplsupport` | Problem reports control panel | Disabled | Disabled | Disabled |
| `WerSvc` | Windows error reporting | Disabled | Disabled | Disabled |
| `whesvc` | Windows health and optimised experiences | Disabled | Disabled | unchanged |
| `WinDefend` | Microsoft Defender antivirus | Removed | Removed if Defender removed | Removed if Defender removed |
| `wisvc` | Windows Insider service | Disabled | Disabled | Disabled |
| `wmiApSrv` | WMI performance adapter | Disabled | Disabled | Manual |
| `WMPNetworkSvc` | Media Player network sharing | Disabled | Disabled | Disabled |
| `WpcMonSvc` | Parental controls | Disabled | Disabled | Disabled |
| `WPDBusEnum` | Portable device enumerator | Disabled | Disabled | Disabled |
| `WpnService` | Notification platform | Disabled (Automatic if Search ticked) | Disabled (Automatic if Search ticked) | Automatic |
| `WpnUserService` | Per-user notifications | Disabled (Automatic if Search ticked) | Disabled (Automatic if Search ticked) | Automatic |
| `WSAIFabricSvc` | Windows AI fabric | Disabled | Disabled | unchanged |
| `WSearch` | Windows Search indexing | Disabled (Automatic if Search ticked) | Disabled (Automatic if Search ticked) | Automatic |
| `WSService` | Windows Store service (older builds) | Disabled | Disabled if Store removed | Disabled if Store removed |
| `wuauserv` | Windows Update | Removed | unchanged | Manual |
| `XblAuthManager` | Xbox sign-in | Disabled | Disabled if Store removed | Disabled if Store removed |
| `XblGameSave` | Xbox cloud saves | Disabled | Disabled if Store removed | Disabled if Store removed |
| `XboxGipSvc` | Xbox accessory management | Disabled | Disabled if Store removed | Disabled if Store removed |
| `XboxNetApiSvc` | Xbox networking | Disabled | Disabled if Store removed | Disabled if Store removed |
