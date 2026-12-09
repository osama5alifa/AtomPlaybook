@echo off
title Disable Prefetching
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
set "_bad="
call :svc SysMain 4
sc stop SysMain >nul 2>&1
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management\PrefetchParameters" /v "EnablePrefetcher" /t REG_DWORD /d "0" /f >nul
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management\PrefetchParameters" /v "EnableSuperfetch" /t REG_DWORD /d "0" /f >nul
if defined _bad (
  echo FAILED for:%_bad%. Windows refused the change.
) else (
  echo Prefetching off. Use this on an SSD only. Restart the PC to finish.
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
