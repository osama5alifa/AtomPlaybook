@echo off
title Revert Memory Compression
echo Enabling Memory Compression...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
powershell -Command "Enable-MMAgent -MemoryCompression" >nul 2>&1
echo Memory Compression enabled.
pause
