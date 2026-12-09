@echo off
title Disable Windows Image Acquisition
echo Disabling Windows Image Acquisition...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
sc config stisvc start= disabled >nul
sc stop stisvc >nul 2>&1
echo Windows Image Acquisition disabled.
pause
