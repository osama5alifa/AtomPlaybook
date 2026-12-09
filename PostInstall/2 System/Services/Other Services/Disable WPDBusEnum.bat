@echo off
title Disable WPDBusEnum
echo Disabling WPDBusEnum...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
sc config WPDBusEnum start= disabled >nul
sc stop WPDBusEnum >nul 2>&1
echo WPDBusEnum disabled.
pause
