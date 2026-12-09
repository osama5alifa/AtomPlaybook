@echo off
title Revert Windows Transparency effects
echo Revert Windows Transparency effects...
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize" /v "EnableTransparency" /t REG_DWORD /d 1 /f >nul 2>&1
echo Done. Sign out and in again.
pause
