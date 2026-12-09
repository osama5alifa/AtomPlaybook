@echo off
title Disable BD PROCHOT
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
echo BD PROCHOT is a BIOS setting. Windows has no switch for it.
echo.
echo WARNING: without it the CPU ignores heat signals from the board. This may damage hardware.
echo Look for: BD PROCHOT or Bi-directional PROCHOT. Set it to Disabled.
echo Many boards do not show it.
echo.
choice /c YN /n /m "Restart into the BIOS now? (Y/N): "
if errorlevel 2 exit /b
echo Restarting into the BIOS in 10 seconds. Save your work. To stop it, run: shutdown /a
shutdown /r /fw /t 10 || (
  echo This PC did not accept the restart to BIOS. Restart by hand and press DEL or F2.
  pause
)
