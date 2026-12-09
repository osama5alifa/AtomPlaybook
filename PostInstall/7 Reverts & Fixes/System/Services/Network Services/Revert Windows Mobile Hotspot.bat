@echo off
title Revert Windows Mobile Hotspot
echo Reverting Windows Mobile Hotspot...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
sc config icssvc start= demand >nul
sc start icssvc >nul 2>&1
echo Windows Mobile Hotspot reverted.
pause