@echo off
title Enable Container Context Menu
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
reg add "HKLM\SOFTWARE\Classes\DesktopBackground\Shell\NVIDIAContainer" /v "MUIVerb" /t REG_SZ /d "NVIDIA Container" /f >nul
reg add "HKLM\SOFTWARE\Classes\DesktopBackground\Shell\NVIDIAContainer" /v "SubCommands" /t REG_SZ /d "" /f >nul
reg add "HKLM\SOFTWARE\Classes\DesktopBackground\Shell\NVIDIAContainer" /v "Position" /t REG_SZ /d "Bottom" /f >nul
reg add "HKLM\SOFTWARE\Classes\DesktopBackground\Shell\NVIDIAContainer\shell\01on" /v "MUIVerb" /t REG_SZ /d "Turn on (NVIDIA Control Panel works)" /f >nul
reg add "HKLM\SOFTWARE\Classes\DesktopBackground\Shell\NVIDIAContainer\shell\01on\command" /ve /t REG_SZ /d "powershell.exe -NoProfile -WindowStyle Hidden -Command Start-Process cmd.exe -Verb RunAs -WindowStyle Hidden -ArgumentList '/c sc config NVDisplay.ContainerLocalSystem start= auto & sc start NVDisplay.ContainerLocalSystem'" /f >nul
reg add "HKLM\SOFTWARE\Classes\DesktopBackground\Shell\NVIDIAContainer\shell\02off" /v "MUIVerb" /t REG_SZ /d "Turn off" /f >nul
reg add "HKLM\SOFTWARE\Classes\DesktopBackground\Shell\NVIDIAContainer\shell\02off\command" /ve /t REG_SZ /d "powershell.exe -NoProfile -WindowStyle Hidden -Command Start-Process cmd.exe -Verb RunAs -WindowStyle Hidden -ArgumentList '/c sc config NVDisplay.ContainerLocalSystem start= disabled & sc stop NVDisplay.ContainerLocalSystem'" /f >nul
echo NVIDIA Container menu added to the desktop right-click menu.
pause
exit /b
