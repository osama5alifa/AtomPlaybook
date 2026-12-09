@echo off
title Revert TCP Settings
echo Reverting TCP settings to defaults...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
netsh int tcp set global autotuninglevel=normal >nul
netsh int tcp set global chimney=enabled >nul
netsh int tcp set global rss=enabled >nul
netsh int tcp set global netdma=enabled >nul
netsh int tcp set global dca=enabled >nul
netsh int tcp set global timestamps=default >nul
netsh int tcp set global ecncapability=default >nul
netsh int tcp set global initialRto=3000 >nul
netsh int tcp set global rsc=enabled >nul
netsh int tcp set global maxsynretransmissions=4 >nul
netsh int tcp set global nonsackrttresiliency=default >nul
netsh int tcp set global fastopen=disabled >nul
netsh int tcp set global hystart=enabled >nul
netsh int tcp set global pacingprofile=off >nul
echo TCP settings reverted to defaults.
pause
