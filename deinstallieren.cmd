@echo off
rem Time. Out. - wieder entfernen
reg delete "HKCU\Software\Microsoft\Office\16.0\WEF\Developer" /v "9fd00e95-2a3f-4398-8b1d-d84a75ded035" /f >nul 2>&1
if exist "%LOCALAPPDATA%\TimeOut\manifest.xml" del "%LOCALAPPDATA%\TimeOut\manifest.xml"
echo Time. Out. wurde entfernt. PowerPoint neu starten.
pause
