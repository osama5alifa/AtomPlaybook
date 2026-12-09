@echo off
title Disable Print Spooler

set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
echo Disable Print Spooler...
reg add "HKLM\SYSTEM\CurrentControlSet\Services\Spooler" /v "Start" /t REG_DWORD /d "4" /f
reg add "HKLM\SYSTEM\CurrentControlSet\Services\PrintNotify" /v "Start" /t REG_DWORD /d "4" /f
sc stop Spooler >nul 2>&1 & sc config Spooler start= disabled >nul 2>&1
sc stop PrintNotify >nul 2>&1 & sc config PrintNotify start= disabled >nul 2>&1
echo Done.
pause
