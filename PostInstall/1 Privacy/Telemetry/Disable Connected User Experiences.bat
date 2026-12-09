@echo off
title Disable Connected User Experiences
echo Disabling Connected User Experiences and Telemetry...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
sc config diagtrack start= disabled >nul
sc stop diagtrack >nul 2>&1
sc config dmwappushservice start= disabled >nul
sc stop dmwappushservice >nul 2>&1
echo Connected User Experiences disabled.
pause
