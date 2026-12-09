@echo off
title Revert Aero Peek Animations
echo Revert Aero Peek Animations...
reg add "HKCU\Software\Microsoft\Windows\DWM" /v "EnableAeroPeek" /t REG_DWORD /d 1 /f >nul 2>&1
reg delete "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "DisallowShaking" /f >nul 2>&1
echo Done. Sign out and in again.
pause
