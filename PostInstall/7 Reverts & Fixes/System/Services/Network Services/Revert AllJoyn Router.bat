@echo off
title Revert AllJoyn Router
echo Reverting AllJoyn Router...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
sc config AJRouter start= demand >nul
sc start AJRouter >nul 2>&1
echo AllJoyn Router reverted.
pause