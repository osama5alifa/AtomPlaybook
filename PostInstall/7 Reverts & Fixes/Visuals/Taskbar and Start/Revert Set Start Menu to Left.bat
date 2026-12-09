@echo off
title Revert Start Menu Position
echo Reverting Start Menu Position...
REG ADD "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v TaskbarAl /t REG_DWORD /d 1 /f >nul 2>&1
echo Done.
pause
