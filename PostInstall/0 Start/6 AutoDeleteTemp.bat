@echo off
title Clean Temp Files
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
echo Cleaning temporary files...
ipconfig /flushdns
del "%LocalAppData%\Microsoft\Windows\INetCache\." /s /f /q >nul 2>&1
del "%AppData%\Local\Microsoft\Windows\INetCookies\." /s /f /q >nul 2>&1
del "%temp%" /s /f /q >nul 2>&1
del "%AppData%\Discord\Cache\." /s /f /q >nul 2>&1
del "%AppData%\Discord\Code Cache\." /s /f /q >nul 2>&1
del "%ProgramData%\USOPrivate\UpdateStore" /s /f /q >nul 2>&1
del "%ProgramData%\USOShared\Logs" /s /f /q >nul 2>&1
del "C:\Windows\System32\SleepStudy" /s /f /q >nul 2>&1
rmdir /S /Q "%AppData%\Local\Microsoft\Windows\INetCache\" >nul 2>&1
rmdir /S /Q "%AppData%\Local\Microsoft\Windows\INetCookies" >nul 2>&1
rmdir /S /Q "%LocalAppData%\Microsoft\Windows\WebCache" >nul 2>&1
rmdir /S /Q "%AppData%\Local\Temp\" >nul 2>&1
rd "%AppData%\Discord\Cache" /s /q >nul 2>&1
rd "%AppData%\Discord\Code Cache" /s /q >nul 2>&1
rd "%SystemDrive%\$GetCurrent" /s /q >nul 2>&1
rd "%SystemDrive%\$SysReset" /s /q >nul 2>&1
rd "%SystemDrive%\$Windows.~BT" /s /q >nul 2>&1
rd "%SystemDrive%\$Windows.~WS" /s /q >nul 2>&1
rd "%SystemDrive%\$WinREAgent" /s /q >nul 2>&1
rd "%SystemDrive%\OneDriveTemp" /s /q >nul 2>&1
del "%WINDIR%\Logs" /s /f /q >nul 2>&1
rd /s /q "%LocalAppData%\Temp" >nul 2>&1
rd /s /q "%LocalAppData%\Temp\mozilla-temp-files" >nul 2>&1
rmdir /s /q "%SystemRoot%\System32\SleepStudy" >nul 2>&1
if not exist "%temp%" md "%temp%" >nul 2>&1
echo Done.
pause
exit