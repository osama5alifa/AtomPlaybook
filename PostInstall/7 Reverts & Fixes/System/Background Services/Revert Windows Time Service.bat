@echo off
title Revert Windows Time Service
echo Reverting Windows Time Service...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
sc config W32Time start= demand >nul
sc start W32Time >nul 2>&1
echo Windows Time Service reverted.
pause
