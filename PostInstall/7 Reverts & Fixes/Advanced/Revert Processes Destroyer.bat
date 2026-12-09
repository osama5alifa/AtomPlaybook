@echo off
title Revert Processes Destroyer
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
echo Revert Processes Destroyer...
sc config "DiagTrack" start= auto >nul 2>&1
sc config "SysMain" start= auto >nul 2>&1
sc config "WSearch" start= delayed-auto >nul 2>&1
sc config "XboxGipSvc" start= demand >nul 2>&1
sc config "XblAuthManager" start= demand >nul 2>&1
sc config "XblGameSave" start= demand >nul 2>&1
sc config "XboxNetApiSvc" start= demand >nul 2>&1
sc config "RetailDemo" start= demand >nul 2>&1
sc config "dmwappushservice" start= demand >nul 2>&1
sc config "Fax" start= demand >nul 2>&1
sc config "RemoteRegistry" start= disabled >nul 2>&1
sc config "MapsBroker" start= delayed-auto >nul 2>&1
sc config "lfsvc" start= demand >nul 2>&1
sc config "SharedAccess" start= demand >nul 2>&1
sc config "NetTcpPortSharing" start= disabled >nul 2>&1
sc config "PhoneSvc" start= demand >nul 2>&1
sc config "WalletService" start= demand >nul 2>&1
sc config "Spooler" start= auto >nul 2>&1
sc config "TrkWks" start= auto >nul 2>&1
sc config "wuauserv" start= demand >nul 2>&1
sc config "diagnosticshub.standardcollector.service" start= demand >nul 2>&1
echo Done. Restart the PC.
pause
