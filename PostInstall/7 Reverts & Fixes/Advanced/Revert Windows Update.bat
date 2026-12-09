@echo off
title Revert Windows Update
echo Reverting Windows Update...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
sc config wuauserv start= demand >nul
sc start wuauserv >nul 2>&1
sc config bits start= demand >nul
sc start bits >nul 2>&1
sc config dosvc start= delayed-auto >nul
sc start dosvc >nul 2>&1
sc config cryptsvc start= auto >nul
sc start cryptsvc >nul 2>&1
sc config trustedinstaller start= demand >nul
sc start trustedinstaller >nul 2>&1
sc config wsservice start= demand >nul
sc start wsservice >nul 2>&1
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "NoAutoUpdate" /f >nul 2>&1
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "AUOptions" /f >nul 2>&1
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "ScheduledInstallDay" /f >nul 2>&1
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU" /v "ScheduledInstallTime" /f >nul 2>&1
echo Windows Update reverted.
pause