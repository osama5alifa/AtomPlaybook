@echo off
title Optimize TCP Settings
echo Optimizing TCP settings...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
netsh int tcp set global autotuninglevel=disabled >nul
netsh int tcp set global chimney=disabled >nul
netsh int tcp set global rss=enabled >nul
netsh int tcp set global netdma=disabled >nul
netsh int tcp set global dca=disabled >nul
netsh int tcp set global timestamps=disabled >nul
netsh int tcp set global ecncapability=disabled >nul
netsh int tcp set global initialRto=2000 >nul
netsh int tcp set global rsc=disabled >nul
netsh int tcp set global maxsynretransmissions=2 >nul
netsh int tcp set global nonsackrttresiliency=disabled >nul
netsh int tcp set global fastopen=enabled >nul
netsh int tcp set global hystart=disabled >nul
netsh int tcp set global pacingprofile=off >nul
echo TCP settings optimized.
pause
