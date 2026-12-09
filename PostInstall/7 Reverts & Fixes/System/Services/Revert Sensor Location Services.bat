@echo off
title Revert Sensor Location Services
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
echo Reverting Sensor Location Services...
for %%s in (lfsvc MapsBroker SensrSvc SensorDataService SensorMonitoringService) do ( sc config %%s start= demand >nul 2>&1 )
:: Not manual on a clean Windows
for %%s in (MapsBroker) do sc config %%s start= delayed-auto >nul 2>&1
echo Done.
pause
