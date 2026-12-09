@echo off
title Revert WPDBusEnum
echo Reverting WPDBusEnum...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
sc config WPDBusEnum start= demand >nul
sc start WPDBusEnum >nul 2>&1
echo WPDBusEnum reverted.
pause