@echo off
title Disable Memory Compression
echo Disabling Memory Compression...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
powershell -Command "Disable-MMAgent -MemoryCompression" >nul 2>&1
echo Memory Compression disabled.
pause
