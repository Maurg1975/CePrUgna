@echo off
cd /d "%~dp0"
node ..\..\02_TOOLCHAIN\compile_cepr.js PACKAGE.project PACKAGE.cepr PACKAGE ..\..\09_LIBRARIES\FILE_v0.6.0_CRM_RC1\FILE.cpl.json
exit /b %errorlevel%
