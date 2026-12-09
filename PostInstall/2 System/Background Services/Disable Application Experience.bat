@echo off
title Disable Application Experience
echo Disabling Application Experience tasks...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
sc config AeLookupSvc start= disabled >nul 2>&1
sc stop AeLookupSvc >nul 2>&1
sc config pimindexmaintenancesvc start= disabled >nul 2>&1
sc stop pimindexmaintenancesvc >nul 2>&1
echo Application Experience disabled.
pause
