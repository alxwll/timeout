@echo off
rem Time. Out. - Installation fuer PowerPoint (Windows)
rem Kopiert manifest.xml nach %LOCALAPPDATA%\TimeOut und meldet es bei Office an.
rem Es wird nur ein Eintrag fuer den eigenen Benutzer (HKCU) angelegt, keine Adminrechte noetig.

set "ZIEL=%LOCALAPPDATA%\TimeOut"
if not exist "%ZIEL%" mkdir "%ZIEL%"
copy /Y "%~dp0manifest.xml" "%ZIEL%\manifest.xml" >nul

reg add "HKCU\Software\Microsoft\Office\16.0\WEF\Developer" /v "9fd00e95-2a3f-4398-8b1d-d84a75ded035" /t REG_SZ /d "%ZIEL%\manifest.xml" /f >nul

echo.
echo Fertig. PowerPoint komplett schliessen und neu oeffnen.
echo Dann: Start ^> Add-Ins ^> (Weitere Add-Ins / Meine Add-Ins) ^> Entwickler-Add-Ins ^> "Time. Out. Alex"
echo.
pause
