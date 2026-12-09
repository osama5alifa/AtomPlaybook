@echo off
title Revert TCP Offload
echo Enabling TCP Offload...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
netsh int ip set global taskoffload=enabled >nul
reg delete "HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters" /v "DisableTaskOffload" /f >nul 2>&1
echo TCP Offload enabled.
pause
