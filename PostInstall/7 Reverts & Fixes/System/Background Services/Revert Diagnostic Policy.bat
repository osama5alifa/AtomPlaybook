@echo off
title Revert Diagnostic Policy
echo Reverting Diagnostic Policy...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
sc config DPS start= auto >nul
sc start DPS >nul 2>&1
sc config WdiServiceHost start= demand >nul 2>&1
sc start WdiServiceHost >nul 2>&1
sc config WdiSystemHost start= demand >nul 2>&1
sc start WdiSystemHost >nul 2>&1
echo Diagnostic Policy reverted.
pause
