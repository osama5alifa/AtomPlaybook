@echo off
title Enable Windows Firewall (Default)
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
set "_bad="
for %%s in (BFE mpssvc) do call :svc %%s 2
call :svc mpsdrv 3
for %%p in (DomainProfile StandardProfile PublicProfile) do reg add "HKLM\SYSTEM\CurrentControlSet\Services\SharedAccess\Parameters\FirewallPolicy\%%p" /v EnableFirewall /t REG_DWORD /d 1 /f >nul 2>&1
sc start BFE >nul 2>&1
sc start mpssvc >nul 2>&1
netsh advfirewall set allprofiles state on >nul 2>&1
if defined _bad (
  echo FAILED for:%_bad%. Windows refused the change.
) else (
  echo Firewall on. Restart the PC to finish.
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
