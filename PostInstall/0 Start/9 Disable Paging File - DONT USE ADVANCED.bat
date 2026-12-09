@echo off
title Disable Paging File - Advanced Warning
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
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

:: An empty list means: no paging file on any drive
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management" ^
/v PagingFiles /t REG_MULTI_SZ /d "" /f >nul 2>&1

echo.
echo Paging file has been disabled.
echo A system restart is REQUIRED for changes to take effect.
echo.

pause
exit /b
