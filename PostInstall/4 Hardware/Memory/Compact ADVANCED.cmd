@echo off
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
compact /c /s /i /a /exe:LZX "%SystemDrive%\Windows\*"
compact /c /s /i /a /exe:LZX "%SystemDrive%\Program Files\*"
compact /c /s /i /a /exe:LZX "%SystemDrive%\Program Files (x86)\*"
compact /c /s /i /a /exe:LZX "C:\ProgramData\*"
exit