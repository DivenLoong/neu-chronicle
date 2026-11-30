@echo off
setlocal
powershell.exe -NoLogo -NoProfile -ExecutionPolicy Bypass -File "%~dp0deploy\Start-Site.ps1" -Stop
set "SITE_EXIT=%ERRORLEVEL%"
pause
exit /b %SITE_EXIT%
