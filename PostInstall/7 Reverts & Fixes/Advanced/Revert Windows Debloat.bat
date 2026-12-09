@echo off
title Revert Windows Debloat
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
echo Revert Windows Debloat...
schtasks /change /tn "Microsoft\Windows\Application Experience\Microsoft Compatibility Appraiser" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\Application Experience\PcaPatchDbTask" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\Application Experience\ProgramDataUpdater" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\Application Experience\StartupAppTask" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\Autochk\Proxy" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\Customer Experience Improvement Program\Consolidator" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\Customer Experience Improvement Program\UsbCeip" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\Defrag\ScheduledDefrag" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\Device Information\Device" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\Device Information\Device User" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\DiskCleanup\SilentCleanup" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\DiskDiagnostic\Microsoft-Windows-DiskDiagnosticDataCollector" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\DiskFootprint\Diagnostics" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\DiskFootprint\StorageSense" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\DUSM\dusmtask" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\EnterpriseMgmt\MDMMaintenenceTask" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\Feedback\Siuf\DmClient" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\Feedback\Siuf\DmClientOnScenarioDownload" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\Flighting\FeatureConfig\ReconcileFeatures" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\Flighting\FeatureConfig\UsageDataFlushing" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\Flighting\FeatureConfig\UsageDataReporting" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\Flighting\OneSettings\RefreshCache" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\Input\LocalUserSyncDataAvailable" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\Input\MouseSyncDataAvailable" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\Input\PenSyncDataAvailable" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\Input\TouchpadSyncDataAvailable" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\International\Synchronize Language Settings" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\LanguageComponentsInstaller\Installation" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\LanguageComponentsInstaller\ReconcileLanguageResources" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\LanguageComponentsInstaller\Uninstallation" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\License Manager\TempSignedLicenseExchange" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\Management\Provisioning\Cellular" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\Management\Provisioning\Logon" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\Maintenance\WinSAT" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\Maps\MapsToastTask" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\Maps\MapsUpdateTask" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\Mobile Broadband Accounts\MNO Metadata Parser" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\MUI\LPRemove" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\NetTrace\GatherNetworkInfo" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\PI\Sqm-Tasks" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\Power Efficiency Diagnostics\AnalyzeSystem" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\PushToInstall\Registration" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\Ras\MobilityManager" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\RecoveryEnvironment\VerifyWinRE" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\RemoteAssistance\RemoteAssistanceTask" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\RetailDemo\CleanupOfflineContent" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\Servicing\StartComponentCleanup" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\SettingSync\NetworkStateChangeTask" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\Setup\SetupCleanupTask" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\Setup\SnapshotCleanupTask" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\SpacePort\SpaceAgentTask" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\SpacePort\SpaceManagerTask" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\Speech\SpeechModelDownloadTask" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\Storage Tiers Management\Storage Tiers Management Initialization" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\Sysmain\ResPriStaticDbSync" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\Sysmain\WsSwapAssessmentTask" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\Task Manager\Interactive" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\TPM\Tpm-HASCertRetr" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\TPM\Tpm-Maintenance" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\UPnP\UPnPHostConfig" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\WDI\ResolutionHost" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\Windows Filtering Platform\BfeOnServiceStartTypeChange" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\WOF\WIM-Hash-Management" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\WOF\WIM-Hash-Validation" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\WwanSvc\NotificationTask" /enable >nul 2>&1
schtasks /change /tn "Microsoft\Windows\WwanSvc\OobeDiscovery" /enable >nul 2>&1
echo Done. Restart the PC.
pause
