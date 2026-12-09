@echo off
title Revert Disable Office Telemetry Registry
echo Revert Disable Office Telemetry Registry...
reg delete "HKCU\Software\Microsoft\Office\Common\ClientTelemetry" /v "DisableTelemetry" /f >nul 2>&1
reg delete "HKCU\Software\Microsoft\Office\16.0\Common" /v "sendcustomerdata" /f >nul 2>&1
reg delete "HKCU\Software\Microsoft\Office\16.0\Common\Feedback" /v "enabled" /f >nul 2>&1
reg delete "HKCU\Software\Microsoft\Office\16.0\Common\Feedback" /v "includescreenshot" /f >nul 2>&1
reg delete "HKCU\Software\Microsoft\Office\16.0\Outlook\Options\Mail" /v "EnableLogging" /f >nul 2>&1
reg delete "HKCU\Software\Microsoft\Office\16.0\Word\Options" /v "EnableLogging" /f >nul 2>&1
reg delete "HKCU\Software\Microsoft\Office\Common\ClientTelemetry" /v "SendTelemetry" /f >nul 2>&1
reg delete "HKCU\Software\Microsoft\Office\16.0\Common" /v "qmenable" /f >nul 2>&1
reg delete "HKCU\Software\Microsoft\Office\16.0\Common" /v "updatereliabilitydata" /f >nul 2>&1
reg delete "HKCU\Software\Microsoft\Office\16.0\Common\General" /v "shownfirstrunoptin" /f >nul 2>&1
reg delete "HKCU\Software\Microsoft\Office\16.0\Common\General" /v "skydrivesigninoption" /f >nul 2>&1
reg delete "HKCU\Software\Microsoft\Office\16.0\Common\ptwatson" /v "ptwoptin" /f >nul 2>&1
reg delete "HKCU\Software\Microsoft\Office\16.0\Firstrun" /v "disablemovie" /f >nul 2>&1
reg delete "HKCU\Software\Microsoft\Office\16.0\OSM" /v "Enablelogging" /f >nul 2>&1
reg delete "HKCU\Software\Microsoft\Office\16.0\OSM" /v "EnableUpload" /f >nul 2>&1
reg delete "HKCU\Software\Microsoft\Office\16.0\OSM" /v "EnableFileObfuscation" /f >nul 2>&1
reg delete "HKCU\Software\Microsoft\Office\16.0\OSM\preventedapplications" /v "accesssolution" /f >nul 2>&1
reg delete "HKCU\Software\Microsoft\Office\16.0\OSM\preventedapplications" /v "olksolution" /f >nul 2>&1
reg delete "HKCU\Software\Microsoft\Office\16.0\OSM\preventedapplications" /v "onenotesolution" /f >nul 2>&1
reg delete "HKCU\Software\Microsoft\Office\16.0\OSM\preventedapplications" /v "pptsolution" /f >nul 2>&1
reg delete "HKCU\Software\Microsoft\Office\16.0\OSM\preventedapplications" /v "projectsolution" /f >nul 2>&1
reg delete "HKCU\Software\Microsoft\Office\16.0\OSM\preventedapplications" /v "publishersolution" /f >nul 2>&1
reg delete "HKCU\Software\Microsoft\Office\16.0\OSM\preventedapplications" /v "visiosolution" /f >nul 2>&1
reg delete "HKCU\Software\Microsoft\Office\16.0\OSM\preventedapplications" /v "wdsolution" /f >nul 2>&1
reg delete "HKCU\Software\Microsoft\Office\16.0\OSM\preventedapplications" /v "xlsolution" /f >nul 2>&1
reg delete "HKCU\Software\Microsoft\Office\16.0\OSM\preventedsolutiontypes" /v "agave" /f >nul 2>&1
reg delete "HKCU\Software\Microsoft\Office\16.0\OSM\preventedsolutiontypes" /v "appaddins" /f >nul 2>&1
reg delete "HKCU\Software\Microsoft\Office\16.0\OSM\preventedsolutiontypes" /v "comaddins" /f >nul 2>&1
reg delete "HKCU\Software\Microsoft\Office\16.0\OSM\preventedsolutiontypes" /v "documentfiles" /f >nul 2>&1
reg delete "HKCU\Software\Microsoft\Office\16.0\OSM\preventedsolutiontypes" /v "templatefiles" /f >nul 2>&1
echo Done. Restart the PC.
pause
