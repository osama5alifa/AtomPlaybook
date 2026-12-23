@echo off
title Revert Services Extra Bulk
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
echo Reverting Extra Bulk Disabled Services...
set services="diagnosticshub.standardcollector.service" "DiagTrack" "dmwappushservice" "lfsvc" "MapsBroker" "NetTcpPortSharing" "RemoteAccess" "RemoteRegistry" "SharedAccess" "TrkWks" "WbioSrvc" "ndu" "WerSvc" "Spooler" "Fax" "fhsvc" "gupdate" "gupdatem" "stisvc" "AJRouter" "MSDTC" "WpcMonSvc" "PhoneSvc" "PcaSvc" "WPDBusEnum" "seclogon" "lmhosts" "wisvc" "FontCache" "RetailDemo" "ALG" "SCardSvr" "SCPolicySvc" "ScDeviceEnum" "EntAppSvc" "Browser" "BDESVC" "iphlpsvc" "edgeupdate" "MicrosoftEdgeElevationService" "edgeupdatem" "SEMgrSvc" "PerfHost" "WpnService" "DoSvc" "SNMPTrap" "SECOMNService" "autotimesvc" "tzautoupdate" "tapisrv" "HvHost" "vmickvpexchange" "vmicguestinterface" "vmicshutdown" "vmicheartbeat" "vmicvmsession" "vmicrdv" "vmictimesync"
for %%s in (%services%) do ( sc config "%%~s" start= demand >nul 2>&1 )
sc config "DiagTrack" start= demand >nul 2>&1
sc config "SysMain" start= demand >nul 2>&1
sc config "WSearch" start= demand >nul 2>&1
sc config "XboxGipSvc" start= demand >nul 2>&1
sc config "XblAuthManager" start= demand >nul 2>&1
sc config "XblGameSave" start= demand >nul 2>&1
sc config "XboxNetApiSvc" start= demand >nul 2>&1
sc config "RetailDemo" start= demand >nul 2>&1
sc config "dmwappushservice" start= demand >nul 2>&1
sc config "Fax" start= demand >nul 2>&1
sc config "RemoteRegistry" start= demand >nul 2>&1
sc config "MapsBroker" start= demand >nul 2>&1
sc config "lfsvc" start= demand >nul 2>&1
sc config "SharedAccess" start= demand >nul 2>&1
sc config "NetTcpPortSharing" start= demand >nul 2>&1
sc config "PhoneSvc" start= demand >nul 2>&1
sc config "WalletService" start= demand >nul 2>&1
sc config "Spooler" start= demand >nul 2>&1
sc config "TrkWks" start= demand >nul 2>&1
sc config "wuauserv" start= demand >nul 2>&1
sc config "diagnosticshub.standardcollector.service" start= demand >nul 2>&1
:: Services with one copy per user
for %%s in (MessagingService BcastDVRUserService PenService) do reg query "HKLM\SYSTEM\CurrentControlSet\Services\%%s" >nul 2>&1 && reg add "HKLM\SYSTEM\CurrentControlSet\Services\%%s" /v "Start" /t REG_DWORD /d 3 /f >nul 2>&1
:: Not manual on a clean Windows
for %%s in (DiagTrack FontCache iphlpsvc ndu Spooler SysMain TrkWks WpnService) do sc config %%s start= auto >nul 2>&1
for %%s in (DoSvc edgeupdate gupdate MapsBroker WSearch) do sc config %%s start= delayed-auto >nul 2>&1
for %%s in (NetTcpPortSharing RemoteAccess RemoteRegistry tzautoupdate) do sc config %%s start= disabled >nul 2>&1
echo Done.
pause
