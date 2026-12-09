@echo off
title Disable Font Cache

set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
echo Disable Font Cache...
sc stop FontCache >nul 2>&1 & sc config FontCache start= disabled >nul 2>&1
echo Done.
pause
