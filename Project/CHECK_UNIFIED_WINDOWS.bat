@echo off
cd /d "%~dp0"
python VERIFY.py
exit /b %errorlevel%
