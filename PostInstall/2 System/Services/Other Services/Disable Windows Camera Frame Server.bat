@echo off
title Disable Windows Camera Frame Server
echo Disabling Windows Camera Frame Server...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
sc config FrameServer start= disabled >nul
sc stop FrameServer >nul 2>&1
echo Windows Camera Frame Server disabled.
pause
