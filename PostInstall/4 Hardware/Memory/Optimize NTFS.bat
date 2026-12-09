@echo off
title Optimize NTFS
echo Optimizing NTFS settings...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
fsutil behavior set memoryusage 2 >nul
fsutil behavior set disablelastaccess 1 >nul
fsutil behavior set disable8dot3 1 >nul
echo NTFS optimized.
pause
