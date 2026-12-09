@echo off
title Disable Unnecessary Services

set "_f=%~f0"
set "_a=%*"
fltmc >nul 2>&1 || (
  echo Asking for administrator rights...
  powershell -NoProfile -Command "$q=[string][char]34; Start-Process cmd.exe -Verb RunAs -ArgumentList ('/c '+$q+$q+$env:_f+$q+' '+$env:_a+$q)" || pause
  exit /b
)
echo Disable Unnecessary Services...
for %%s in (
    AeLookupSvc ALG AppIDSvc AppMgmt AppReadiness FontCache hidserv ICSSvc IpxlatCfgSvc
    Kdc KtmRm LicenseManager MSDTC NcaSvc NetSetupSvc NetTcpPortSharing PerfHost pla
    RemoteRegistry SCardSvr SmsRouter SNMPTRAP Spectrum SysMain TabletInputService TapiSrv
    TermService UmRdpService WalletService WarpJITSvc wbengine WbioSrvc WcnSvc Wecsvc
    WEPHostSvc WFDSConMgrSvc WiaRpc wisvc WManSvc WpcMonSvc wscsvc fhsvc CDPSvc CDPUserSvc
    DmEnrollmentSvc EFS Fax GraphicsPerfSvc AutoTimeUpdater
) do (
    sc stop %%s >nul 2>&1 & sc config %%s start= disabled >nul 2>&1
)
echo Done.
pause
