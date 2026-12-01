@echo off
title AtomOS - Enable Paging File

net session >nul 2>&1
if %errorlevel% neq 0 (
    echo Requesting administrator rights...
    powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

echo Creating a 4096-16384 MB paging file on %SystemDrive% ...
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management" /v PagingFiles /t REG_MULTI_SZ /d "%SystemDrive%\pagefile.sys 4096 16384" /f >nul
if %errorlevel% neq 0 (
    echo.
    echo FAILED: the paging file setting could not be written.
    pause
    exit /b 1
)

echo Done. The PC restarts now.
shutdown /r /t 0
