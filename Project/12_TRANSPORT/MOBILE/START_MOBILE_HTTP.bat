@echo off
cd /d "%~dp0"
where py >nul 2>nul
if errorlevel 1 (
  python mobile_server.py %*
) else (
  py -3 mobile_server.py %*
)
pause
