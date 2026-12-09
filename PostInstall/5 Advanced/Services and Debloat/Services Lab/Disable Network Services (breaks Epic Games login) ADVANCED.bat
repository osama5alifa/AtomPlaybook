@echo off
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
echo Disabling Network Services

sc config Netman start= disabled >NUL 2>&1
sc config NetSetupSvc start= disabled >NUL 2>&1
sc config netprofm start= disabled >NUL 2>&1
sc config NlaSvc start= disabled >NUL 2>&1
:: sc config NcbService start= disabled >NUL 2>&1 @REM Used only for store apps
sc stop Netman >NUL 2>&1
sc stop NetSetupSvc >NUL 2>&1
sc stop netprofm >NUL 2>&1
sc stop NlaSvc >NUL 2>&1
:: sc stop NcbService >NUL 2>&1