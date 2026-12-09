@echo off
title Revert NTFS Optimization
echo Reverting NTFS settings to defaults...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
fsutil behavior set memoryusage 0 >nul
fsutil behavior set disablelastaccess 0 >nul
fsutil behavior set disable8dot3 0 >nul
echo NTFS settings reverted.
pause
