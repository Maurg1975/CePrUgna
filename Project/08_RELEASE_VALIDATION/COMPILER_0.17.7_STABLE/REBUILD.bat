@echo off
cd /d "%~dp0"
node toolchain\compile_cepr_0176.js DEPENDENCIES\OLDCOPY.cepr DEPENDENCIES\OLDCOPY || exit /b 1
node toolchain\compile_cepr_0176.js TEST\FIXTURE.cepr TEST\FIXTURE_OLD || exit /b 1
node toolchain\compile_cepr_rc4.js TEST\FIXTURE.cepr TEST\FIXTURE || exit /b 1
node toolchain\compile_cepr_rc2.js TEST\MEMCOPYTEST.cepr TEST\MEMCOPYTEST DEPENDENCIES\OLDCOPY.cpl.json DEPENDENCIES\LOCTIMER.cpl.json DEPENDENCIES\FILE.cpl.json || exit /b 1
node toolchain\compile_cepr_0176.js DEPENDENCIES\OLDFILL.cepr DEPENDENCIES\OLDFILL || exit /b 1
node toolchain\compile_cepr_0176.js TEST\FILLFIX.cepr TEST\FILLFIX_OLD || exit /b 1
node toolchain\compile_cepr_rc4.js TEST\FILLFIX.cepr TEST\FILLFIX || exit /b 1
node toolchain\compile_cepr_rc4.js TEST\MEMFILLTEST.cepr TEST\MEMFILLTEST DEPENDENCIES\OLDFILL.cpl.json DEPENDENCIES\LOCTIMER.cpl.json DEPENDENCIES\FILE.cpl.json || exit /b 1
node toolchain\compile_cepr_rc3.js DEPENDENCIES\OLDSEQ.cepr DEPENDENCIES\OLDSEQ || exit /b 1
node toolchain\compile_cepr_rc3.js TEST\SEQFIX.cepr TEST\SEQFIX_OLD || exit /b 1
node toolchain\compile_cepr_rc4.js TEST\SEQFIX.cepr TEST\SEQFIX || exit /b 1
node toolchain\compile_cepr_rc4.js TEST\SEQTEST.cepr TEST\SEQTEST DEPENDENCIES\OLDSEQ.cpl.json DEPENDENCIES\LOCTIMER.cpl.json DEPENDENCIES\FILE.cpl.json || exit /b 1
node toolchain\compile_cepr_rc4.js DEPENDENCIES\OLDTEXT.cepr DEPENDENCIES\OLDTEXT || exit /b 1
node toolchain\compile_cepr_rc4.js TEST\TEXTFIX.cepr TEST\TEXTFIX_OLD || exit /b 1
node toolchain\compile_cepr.js TEST\TEXTFIX.cepr TEST\TEXTFIX || exit /b 1
node toolchain\compile_cepr.js TEST\TEXTPRIMTEST.cepr TEST\TEXTPRIMTEST DEPENDENCIES\OLDTEXT.cpl.json DEPENDENCIES\LOCTIMER.cpl.json DEPENDENCIES\FILE.cpl.json || exit /b 1
python sim\build_combined.py || exit /b 1
node toolchain\compile_cepr.js TEST\COMPILERTEST.cepr TEST\COMPILERTEST DEPENDENCIES\OLDCOPY.cpl.json DEPENDENCIES\OLDFILL.cpl.json DEPENDENCIES\OLDSEQ.cpl.json DEPENDENCIES\OLDTEXT.cpl.json DEPENDENCIES\LOCTIMER.cpl.json DEPENDENCIES\FILE.cpl.json || exit /b 1
