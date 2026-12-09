@echo off
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
echo Disabling nsi (this breaks Exitlag, network dependant apps, games' voicechat)

sc config nsi start= disabled >NUL 2>&1
sc stop nsi >NUL 2>&1