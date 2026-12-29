# Historical Tang test procedure · 2.5.43

This hardware procedure refers to an earlier distribution. For 3.8.0 RC1 Virtual, use the [current test guide](../COLLAUDO380_RC1.md).

Use the current Browser Client and OS 0.16.0. Back up IndexedDB before testing; use scratch resources.
1. Start browser, connect Tang via UART or TCP, enter LINK.
2. EDITOR NEW, OPEN <ID>, BROWSE; edit/save/reopen a scratch file. FILES RUN then open with EDITOR and return. DEV EDIT and BUILD a known CePr source and execute it.
3. Optional: TEXTTEST RUN, COMPILERTEST RUN (load the binaries from current application/validation directories). Compare totals with the accepted logs, export any new log.
4. For endpoint regressions, run selected current examples (INPUTDEMO, VECDEMO, RASDEMO, SOUNDDEMO, SYNTHDEMO, PCMDEMO); verify terminal/prompt, fullscreen and reconnection. Compile from catalog if no ready binary is supplied. Games/MusicDemo are separate distributions.
5. Repeat the essential steps on the other transport if available. Record new observations; no new physical pass is implied by packaging.

6. Load the four current applications; load 08_RELEASE_VALIDATION/FILETEST_0.1.0_STABLE/TEST/FILETEST.bin: run FILETEST RUN on an isolated test database; expect PASS (3/3) and log saved ID. Optional read-only diagnostics can be built on demand from FILE_DIAGNOSTICS.

REGEXTEST 0.1.0 STABLE: load `08_RELEASE_VALIDATION/REGEXTEST_0.1.0_STABLE/TEST/REGEXTEST.bin`, run REGEXTEST RUN, export REGEXTEST_0.1.0_RC1.log. Rebuild with `python 08_RELEASE_VALIDATION/REGEXTEST_0.1.0_STABLE/REBUILD.py`. Seven former modules archived; original sources retained.

Current FILE hardware regression: `08_RELEASE_VALIDATION/FILETEST_0.1.0_STABLE/TEST/FILETEST.bin`, FILETEST RUN, log FILETEST_0.1.0_RC1.log. FILELAB, FILEID and FILEAPITEST original executables archived; source/project pairs retained under FILETEST original/. The persistence host runner rebuilds FILELAB and FILEID in a temporary directory. NOTE and SLOTLEDGER unchanged.

7. Optional: TERMDEMO RUN from 09_LIBRARIES/TERMINAL_v0.1.0_RC1/READY and TIMEROSLAB RUN from 03_OS/CURRENT_EVENTS/09_NATIVE_TIMER. LAB modules remain under 07_MANAGED_MODULES.

8. OS 0.16.0: after loading the resident OS, optionally load R0001–R0020 from 03_OS/CURRENT_EVENTS/10_HARDWARE_TEST and verify HELP, RUN/PING, UNLOAD/reload, then FILES/EDITOR and DEV with expanded registry.
