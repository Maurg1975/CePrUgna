@echo off
cd /d "%~dp0"
node ..\..\02_TOOLCHAIN\compile_cepr.js SEARCH.project SEARCH.cepr SEARCH
exit /b %errorlevel%
