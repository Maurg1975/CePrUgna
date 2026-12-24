@echo off
setlocal
cd /d "%~dp0"
node ..\..\02_TOOLCHAIN\compile_cepr.js PICKER_LIB.project PICKER.cepr PICKER_LIB ..\..\09_LIBRARIES\FILE_v0.5.5_STABLE\FILE.cpl.json || exit /b 1
node ..\..\02_TOOLCHAIN\compile_cepr.js PICKER.project PICKER.cepr PICKER ..\..\09_LIBRARIES\FILE_v0.5.5_STABLE\FILE.cpl.json || exit /b 1
node ..\..\02_TOOLCHAIN\compile_cepr.js EXAMPLE_CONSUMER\USEPICK.project EXAMPLE_CONSUMER\USEPICK.cepr EXAMPLE_CONSUMER\USEPICK PICKER_LIB.cpl.json ..\..\09_LIBRARIES\FILE_v0.5.5_STABLE\FILE.cpl.json || exit /b 1
node ..\..\02_TOOLCHAIN\compile_cepr.js EXAMPLE_CONSUMER\USEPICK_EMPTY.project EXAMPLE_CONSUMER\USEPICK_EMPTY.cepr EXAMPLE_CONSUMER\USEPICK_EMPTY PICKER_LIB.cpl.json ..\..\09_LIBRARIES\FILE_v0.5.5_STABLE\FILE.cpl.json || exit /b 1
endlocal
