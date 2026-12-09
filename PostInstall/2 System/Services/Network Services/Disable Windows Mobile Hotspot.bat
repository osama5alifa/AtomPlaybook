@echo off
title Disable Windows Mobile Hotspot
echo Disabling Windows Mobile Hotspot...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
sc config icssvc start= disabled >nul
sc stop icssvc >nul 2>&1
echo Windows Mobile Hotspot disabled.
pause
