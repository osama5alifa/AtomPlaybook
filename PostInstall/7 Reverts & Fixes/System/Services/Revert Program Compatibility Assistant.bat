@echo off
title Revert Program Compatibility Assistant
echo Reverting Program Compatibility Assistant...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v "DisablePCA" /f >nul 2>&1
sc config PcaSvc start= demand >nul
sc start PcaSvc >nul 2>&1
echo Program Compatibility Assistant reverted.
pause
