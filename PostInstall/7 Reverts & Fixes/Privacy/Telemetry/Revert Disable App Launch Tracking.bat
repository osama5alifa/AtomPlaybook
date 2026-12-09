@echo off
title Revert Disable App Launch Tracking
echo Revert Disable App Launch Tracking...
reg add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "Start_TrackProgs" /t REG_DWORD /d 1 /f >nul 2>&1
echo Done. Restart the PC.
pause
