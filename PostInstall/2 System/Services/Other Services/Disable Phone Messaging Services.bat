@echo off
title Disable Phone Messaging Services

set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
echo Disable Phone Messaging Services...
for %%s in (PhoneSvc EntAppSvc SEMgrSvc) do (
    sc stop %%s >nul 2>&1 & sc config %%s start= disabled >nul 2>&1
)
for %%s in (MessagingService) do reg query "HKLM\SYSTEM\CurrentControlSet\Services\%%s" >nul 2>&1 && reg add "HKLM\SYSTEM\CurrentControlSet\Services\%%s" /v "Start" /t REG_DWORD /d 4 /f >nul 2>&1
echo Done.
pause
