@echo off
title Revert Compact
echo Uncompacting files...
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
compact /u /exe:LZX /s /i /a "%SystemDrive%\Windows\*"
compact /u /exe:LZX /s /i /a "%SystemDrive%\Program Files\*"
compact /u /exe:LZX /s /i /a "%SystemDrive%\Program Files (x86)\*"
compact /u /exe:LZX /s /i /a "%ProgramData%\*"
exit
