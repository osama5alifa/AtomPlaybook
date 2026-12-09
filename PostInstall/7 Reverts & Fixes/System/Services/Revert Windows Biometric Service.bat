@echo off
title Revert Windows Biometric Service
echo Reverting Windows Biometric Service...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
sc config WbioSrvc start= demand >nul
sc start WbioSrvc >nul 2>&1
echo Windows Biometric Service reverted.
pause