@echo off
title Re-enable Telemetry Services
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
echo Re-enabling telemetry services...
for %%s in (DiagTrack dmwappushservice DPS WdiServiceHost WdiSystemHost WMPNetworkSvc WSearch diagnosticshub.standardcollector.service MessagingService) do (
    sc config %%s start= demand >nul 2>&1
)
:: Not manual on a clean Windows
for %%s in (DiagTrack DPS) do sc config %%s start= auto >nul 2>&1
for %%s in (WSearch) do sc config %%s start= delayed-auto >nul 2>&1
echo Done.
pause
