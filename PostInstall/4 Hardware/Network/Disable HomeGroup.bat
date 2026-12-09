@echo off
title Disable HomeGroup
echo Disabling HomeGroup...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
sc config HomeGroupListener start= disabled >nul
sc config HomeGroupProvider start= disabled >nul
sc stop HomeGroupListener >nul 2>&1
sc stop HomeGroupProvider >nul 2>&1
echo HomeGroup disabled.
pause
