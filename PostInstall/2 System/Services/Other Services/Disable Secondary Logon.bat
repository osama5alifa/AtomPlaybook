@echo off
title Disable Secondary Logon
echo Disabling Secondary Logon...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
sc config seclogon start= disabled >nul
sc stop seclogon >nul 2>&1
echo Secondary Logon disabled.
pause
