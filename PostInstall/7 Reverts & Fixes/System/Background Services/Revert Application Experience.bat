@echo off
title Revert Application Experience
echo Reverting Application Experience...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
sc config AeLookupSvc start= demand >nul 2>&1
sc start AeLookupSvc >nul 2>&1
sc config pimindexmaintenancesvc start= demand >nul 2>&1
sc start pimindexmaintenancesvc >nul 2>&1
echo Application Experience reverted.
pause
