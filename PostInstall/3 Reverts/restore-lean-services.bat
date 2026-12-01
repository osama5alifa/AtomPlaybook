@echo off
title AtomOS - Restore lean-profile cuts
echo.
echo Brings back what Tiny and Lite 0.1.0 turn off for fewer processes:
echo   phone and nearby share, built-in VPN, folder sharing, data usage,
echo   notification services, background apps, blocked search host,
echo   System Restore and hibernation.
echo Removed Windows features and apps are not reinstalled.
echo.

net session >nul 2>&1
if %errorlevel% neq 0 (
    echo Requesting administrator rights...
    powershell -NoProfile -Command "Start-Process -FilePath '%~f0' -Verb RunAs"
    exit /b
)

rem  Service name and start type: 2 = automatic, 3 = manual
call :service CDPSvc 2
call :service CDPUserSvc 2
call :service RasMan 2
call :service SstpSvc 3
call :service LanmanServer 2
call :service DusmSvc 2
call :service Ndu 2
call :service InventorySvc 3
call :service whesvc 3
call :service WSAIFabricSvc 3
call :service WpnService 2
call :service WpnUserService 2
call :service DevicesFlowUserSvc 3
call :service VSS 3

echo Removing process blocks...
for %%P in (CompatTelRunner.exe DeviceCensus.exe AggregatorHost.exe SearchHost.exe) do (
    reg delete "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Image File Execution Options\%%P" /v Debugger /f >nul 2>&1
)

echo Allowing background apps...
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows\AppPrivacy" /v LetAppsRunInBackground /f >nul 2>&1

echo Turning System Restore and hibernation back on...
reg add "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\SystemRestore" /v DisableSR /t REG_DWORD /d 0 /f >nul
reg delete "HKLM\SOFTWARE\Policies\Microsoft\Windows NT\SystemRestore" /v DisableConfig /f >nul 2>&1
powercfg /h on

echo.
echo Done. Restart the PC to finish.
pause
exit /b

:service
reg query "HKLM\SYSTEM\CurrentControlSet\Services\%1" >nul 2>&1
if %errorlevel% neq 0 exit /b
reg add "HKLM\SYSTEM\CurrentControlSet\Services\%1" /v Start /t REG_DWORD /d %2 /f >nul
echo   %1 restored
exit /b
