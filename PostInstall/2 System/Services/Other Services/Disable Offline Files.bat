@echo off
title Disable Offline Files
echo Disabling Offline Files...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
sc config CscService start= disabled >nul
sc stop CscService >nul 2>&1
echo Offline Files disabled.
pause
