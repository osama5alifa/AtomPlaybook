@echo off
title Disable Paging File - Advanced Warning

net session >nul 2>&1
if %errorlevel% neq 0 (
    echo Requesting administrator rights...
    powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

echo ===============================================
echo   WARNING: DISABLING THE WINDOWS PAGING FILE
echo ===============================================
echo.
echo - May cause system instability
echo - Can lead to crashes or BSODs on low RAM systems
echo - NOT recommended for systems with less than 16GB RAM
echo - Changes require a SYSTEM RESTART
echo.
echo This tweak is intended for advanced users only.
echo.
choice /c YN /n /m "Do you want to continue? (Y/N): "

if errorlevel 2 (
    echo.
    echo Operation cancelled by user.
    timeout /t 2 >nul
    exit /b
)

echo.
echo Disabling paging file...

:: An empty list means no paging file at all (this also ends automatic management)
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management" ^
/v PagingFiles /t REG_MULTI_SZ /d "" /f >nul
if %errorlevel% neq 0 (
    echo.
    echo FAILED: the paging file setting could not be written.
    pause
    exit /b 1
)

echo.
echo Paging file has been disabled.
echo A system restart is REQUIRED for changes to take effect.
echo.

pause
exit /b
