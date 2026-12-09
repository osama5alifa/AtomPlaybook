@echo off
title Network default
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
echo Setting the network back to the Windows defaults...
netsh interface teredo set state type=default
netsh interface 6to4 set state default
netsh interface isatap set state default
netsh int ip set global taskoffload=enabled
netsh int tcp set global timestamps=default
netsh int tcp set heuristics default
netsh int tcp set global autotuninglevel=normal
netsh int tcp set global ecncapability=default
netsh int tcp set global rss=default
netsh int tcp set global rsc=default
:: Old Windows versions only. Newer ones do not know these options.
netsh int tcp set global chimney=default >nul 2>&1
netsh int tcp set global congestionprovider=default >nul 2>&1
netsh int tcp set global dca=enabled >nul 2>&1
netsh int tcp set global netdma=enabled >nul 2>&1
netsh int tcp set security mpp=default >nul 2>&1
netsh int tcp set security profiles=default >nul 2>&1
powershell -NoProfile -Command "Set-NetTCPSetting -SettingName '*' -ForceWS Enabled -EA 0"
for /f "delims=" %%i in ('reg query "HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters\Interfaces" ^| find "{"') do (
  reg delete "%%i" /v TcpAckFrequency /f >nul 2>&1
  reg delete "%%i" /v TcpDelAckTicks /f >nul 2>&1
  reg delete "%%i" /v TCPNoDelay /f >nul 2>&1
)
:: an older tweak set WMI to manual
sc config Winmgmt start= auto >nul 2>&1
netsh int ip reset
netsh winsock reset
echo Done. Restart the PC to finish.
pause
