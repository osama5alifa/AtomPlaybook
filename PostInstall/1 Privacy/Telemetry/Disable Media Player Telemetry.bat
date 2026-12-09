@echo off
title Disable Media Player Telemetry

echo Disable Media Player Telemetry...
reg add "HKCU\SOFTWARE\Microsoft\MediaPlayer\Preferences" /v "UsageTracking" /t REG_DWORD /d "0" /f
echo Done.
pause
