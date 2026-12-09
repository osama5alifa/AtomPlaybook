@echo off
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
echo Disabling KeyIso (this breaks Logitech GHub and NVCleanstall driver downloader)

sc config KeyIso start= disabled >NUL 2>&1
sc stop KeyIso >NUL 2>&1