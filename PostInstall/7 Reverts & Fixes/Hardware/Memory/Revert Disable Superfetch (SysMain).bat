@echo off
title Revert SysMain (Superfetch)
echo Enabling SysMain...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
sc config SysMain start= auto >nul
sc start SysMain >nul 2>&1
echo SysMain enabled.
pause
