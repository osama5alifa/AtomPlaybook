@echo off
title Revert Remove Task View icon
echo Revert Remove Task View icon...
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "ShowTaskViewButton" /t REG_DWORD /d 1 /f >nul 2>&1
echo Done. Sign out and in again.
pause
