@echo off
title Re-enable Geolocation and Sensors
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
for %%s in (SensorService SensorDataService lfsvc MapsBroker) do (
    sc config %%s start= demand >nul 2>&1
)
sc config MapsBroker start= delayed-auto >nul 2>&1
echo Done.
pause
