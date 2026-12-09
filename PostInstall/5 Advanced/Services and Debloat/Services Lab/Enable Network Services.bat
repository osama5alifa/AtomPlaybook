@echo off
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
echo Enabling Network Services

sc config NetSetupSvc start= demand >NUL 2>&1
sc config Netman start= demand >NUL 2>&1
sc config netprofm start= demand >NUL 2>&1
sc config NlaSvc start= auto >NUL 2>&1
:: sc config NcbService start= demand >NUL 2>&1 @REM Used only for store apps
sc start Netman >NUL 2>&1
sc start netprofm >NUL 2>&1
sc start NlaSvc >NUL 2>&1
sc start NetSetupSvc >NUL 2>&1
:: sc start NcbService >NUL 2>&1