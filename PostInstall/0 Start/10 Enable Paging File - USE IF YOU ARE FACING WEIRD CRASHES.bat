@echo off
title Enable Paging File
set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
:: Page file on the Windows drive: 4 GB, can grow to 16 GB
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Memory Management" /v PagingFiles /t REG_MULTI_SZ /d "%SystemDrive%\pagefile.sys 4096 16384" /f >nul || ( echo FAILED. The page file was not changed. & pause & exit /b 1 )
echo Page file set to 4096 - 16384 MB.
echo Restarting in 15 seconds. Save your work. To stop it, run: shutdown /a
shutdown /r /t 15
