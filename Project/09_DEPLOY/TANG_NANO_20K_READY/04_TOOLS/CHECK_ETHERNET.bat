@echo off
cd /d "%~dp0"
py -3 CHECK_ETHERNET.py
if errorlevel 9009 python CHECK_ETHERNET.py
pause
