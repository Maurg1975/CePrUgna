@echo off
cd /d "%~dp0"
py -3 VERIFY_DEPLOY.py
if errorlevel 9009 python VERIFY_DEPLOY.py
pause
