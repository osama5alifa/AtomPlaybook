@echo off
title Revert Disable Notifications
echo Revert Disable Notifications...
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\PushNotifications" /v "ToastEnabled" /t REG_DWORD /d 1 /f >nul 2>&1
echo Done. Sign out and in again.
pause
