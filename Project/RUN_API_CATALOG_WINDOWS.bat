@echo off
setlocal
set "ROOT=%~dp0"
set "SCRIPT=%ROOT%02_TOOLCHAIN\API_CATALOG\api_catalog.py"
set "OUTPUT=%ROOT%results\API_CATALOG"
where py >nul 2>&1
if not errorlevel 1 (
  py -3 "%SCRIPT%" build --suite "%ROOT%." --output "%OUTPUT%"
) else (
  where python >nul 2>&1
  if errorlevel 1 (
    echo ERROR: Python 3 is required for API Catalog.
    exit /b 2
  )
  python "%SCRIPT%" build --suite "%ROOT%." --output "%OUTPUT%"
)
set "RESULT=%ERRORLEVEL%"
if not "%RESULT%"=="0" exit /b %RESULT%
echo PASS: results\API_CATALOG\API_CATALOG.html
start "" "%OUTPUT%\API_CATALOG.html"
exit /b 0
