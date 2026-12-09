@echo off
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
sc config BTAGService start= disabled
sc config bthserv start= disabled
sc config BluetoothUserService start= disabled
sc config RmSvc start= disabled
sc config BthAvctpSvc start= disabled