@echo off
setlocal
powershell.exe -NoLogo -NoProfile -ExecutionPolicy Bypass -File "%~dp0deploy\Start-Site.ps1" %*
set "SITE_EXIT=%ERRORLEVEL%"
if /I not "%~1"=="-NoBrowser" pause
exit /b %SITE_EXIT%
