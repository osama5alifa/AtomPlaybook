@echo off
title Revert Privacy Telemetry Services
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
echo Revert Privacy Telemetry Services...
sc config "DiagTrack" start= auto >nul 2>&1
sc config "dmwappushservice" start= demand >nul 2>&1
sc config "DPS" start= auto >nul 2>&1
sc config "WdiServiceHost" start= demand >nul 2>&1
sc config "WdiSystemHost" start= demand >nul 2>&1
sc config "diagnosticshub.standardcollector.service" start= demand >nul 2>&1
sc config "WMPNetworkSvc" start= demand >nul 2>&1
sc config "WSearch" start= delayed-auto >nul 2>&1
sc config "RetailDemo" start= demand >nul 2>&1
echo Done. Restart the PC.
pause
