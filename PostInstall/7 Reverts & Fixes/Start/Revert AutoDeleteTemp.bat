@echo off
title Revert AutoDeleteTemp - Warning Only
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
echo ==============================================
echo Cannot undo file deletion. This tweak permanently
echo removed temporary files from your system.
echo ==============================================
echo If needed, temporary files will be recreated
echo automatically by Windows and apps over time.
pause
exit
