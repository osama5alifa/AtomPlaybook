@echo off
title Disable TCP/IP NetBIOS Helper
echo Disabling TCP/IP NetBIOS Helper...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
sc config lmhosts start= disabled >nul
sc stop lmhosts >nul 2>&1
echo TCP/IP NetBIOS Helper disabled.
pause
