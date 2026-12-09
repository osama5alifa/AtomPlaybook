@echo off
title Revert Disable Media Player Telemetry
echo Re-enabling Media Player Telemetry...
reg delete "HKCU\SOFTWARE\Microsoft\MediaPlayer\Preferences" /v "UsageTracking" /f >nul 2>&1
echo Done.
pause
