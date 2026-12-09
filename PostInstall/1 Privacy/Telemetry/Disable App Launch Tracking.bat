@echo off
title Disable App Launch Tracking

echo Disable App Launch Tracking...
reg add "HKCU\SOFTWARE\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "Start_TrackProgs" /t REG_DWORD /d "0" /f
echo Done.
pause
