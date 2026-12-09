@echo off
title Disable Game Mode

echo Disable Game Mode...
reg add "HKEY_CURRENT_USER\SYSTEM\GameConfigStore\Children\fefe78e0-cf54-411d-9154-04b8f488bea2" /v "Flags" /t REG_DWORD /d "529" /f
echo Done.
pause
