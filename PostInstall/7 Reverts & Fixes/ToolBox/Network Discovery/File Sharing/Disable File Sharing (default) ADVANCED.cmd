@echo off
title Disable File Sharing (default)
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
set "_bad="
powershell -NoProfile -Command "Disable-NetAdapterBinding -Name '*' -ComponentID ms_msclient,ms_server,ms_lltdio,ms_rspndr"
powershell -NoProfile -Command "Get-ChildItem 'HKLM:\SYSTEM\CurrentControlSet\Services\NetBT\Parameters\Interfaces' | ForEach-Object { Set-ItemProperty $_.PSPath NetbiosOptions 2 -Type DWord }"
call :svc NetBT 4
:: saved private networks become public
powershell -NoProfile -Command "Get-ChildItem 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion\NetworkList\Profiles' | Where-Object { $_.GetValue('Category') -eq 1 } | ForEach-Object { Set-ItemProperty $_.PSPath Category 0 }"
powershell -NoProfile -Command "Get-NetFirewallRule -Group '@FirewallAPI.dll,-28502','@FirewallAPI.dll,-32752' -EA 0 | Where-Object { $_.Profile -like '*Private*' } | Disable-NetFirewallRule"
choice /c YN /n /m "Remove Network from the Explorer sidebar? (Y/N): "
if not errorlevel 2 reg add "HKCU\SOFTWARE\Classes\CLSID\{F02C1A0D-BE21-4350-88B0-7367FC96EF3C}" /v "System.IsPinnedToNameSpaceTree" /t REG_DWORD /d "0" /f >nul
if defined _bad (
  echo FAILED for:%_bad%. Windows refused the change.
) else (
  echo Done. Restart the PC to finish.
)
pause
exit /b

:svc
:: %1 service name, %2 start type: 1 system, 2 automatic, 3 manual, 4 disabled
reg query "HKLM\SYSTEM\CurrentControlSet\Services\%~1" >nul 2>&1 || exit /b 0
reg add "HKLM\SYSTEM\CurrentControlSet\Services\%~1" /v Start /t REG_DWORD /d %2 /f >nul 2>&1 && exit /b 0
set "_m=demand"
if "%2"=="1" set "_m=system"
if "%2"=="2" set "_m=auto"
if "%2"=="4" set "_m=disabled"
sc config "%~1" start= %_m% >nul 2>&1 && exit /b 0
set "_bad=%_bad% %~1"
exit /b 1
