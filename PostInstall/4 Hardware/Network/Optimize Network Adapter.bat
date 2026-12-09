@echo off
title Optimize Network Adapter
echo Optimizing network adapter settings...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
for /f "delims=" %%i in ('reg query "HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters\Interfaces" ^| find "{"') do (
    reg add "%%i" /v "TcpAckFrequency" /t REG_DWORD /d 1 /f >nul
    reg add "%%i" /v "TCPNoDelay" /t REG_DWORD /d 1 /f >nul
    reg add "%%i" /v "TcpDelAckTicks" /t REG_DWORD /d 0 /f >nul
)
echo Network adapter optimized.
pause
