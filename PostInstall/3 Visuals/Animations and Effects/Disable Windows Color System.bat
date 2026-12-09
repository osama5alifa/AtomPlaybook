@echo off
title Disable Windows Color System
echo Disabling Windows Color System...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
sc config WcsPlugInService start= disabled >nul
sc stop WcsPlugInService >nul 2>&1
echo Windows Color System disabled.
pause
