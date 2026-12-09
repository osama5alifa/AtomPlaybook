@echo off
title Disable Program Compatibility Assistant
echo Disabling Program Compatibility Assistant...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\AppCompat" /v "DisablePCA" /t REG_DWORD /d 1 /f >nul
sc config PcaSvc start= disabled >nul
sc stop PcaSvc >nul 2>&1
echo Program Compatibility Assistant disabled.
pause
