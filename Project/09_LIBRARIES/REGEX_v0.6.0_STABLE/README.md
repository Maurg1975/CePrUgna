# CePrUgna REGEX v0.6.0 STABLE

Date: 2026-11-21. Promoted unmodified from v0.6.0 RC2 OPTIMIZED after Tang Nano 20K acceptance of all requested hardware tests (including two consecutive REGEXSCRATCHTEST RUN commands). The test binaries keep their original RC2 banners deliberately.

REGEX uses MEMORY v0.1.0 STABLE via the existing OS DMA1 allocator, without OS, FPGA, Browser Client, or compiler changes. The library adds long search APIs (SEARCHL, MATCHL, FINDNEXTL, LONGEND) for texts up to 65,532 bytes while retaining the v0.5 API. Old REPLACEALL/capture operations still have their original 4-KiB text boundary.

Optimization: a 512-byte private static REPLACEALL scratch is used for short outputs. On attempting byte 513, an allocator MARK/ALLOC sequence supplies temporary SDRAM storage and a scoped RELEASE frees it on completion or error. The NFA state/capture workspaces remain static for predictable performance; the implementation is not reentrant. Binary saving measured on REGEX4KTEST: 2,865 bytes (5.62%), with approximately 0.18% more ISA3 emulator instructions on the replacement regression.

Content:
- LIBRARY/REGEX.cepr, .project, .asm, .cpl.json, .sdk-project: byte-identical RC2 candidate
- DEPENDENCIES/MEMORY_v0.1.0_STABLE.cpl.json: standalone build dependency
- TESTS: five native hardware modules, including SCRATCHTEST
- REGRESSION: BOUNDTEST and REPTEST source/bin
- VERIFY_REPRODUCIBLE.py: rebuild library and native test modules using the suite compiler
- HARDWARE_ACCEPTANCE_2026-11-21.md and VALIDATION/RESULTS.json: acceptance and remaining boundaries

Run the tests on OS 0.15.3 using each TESTS/<name>/<name>.bin:
```
REGEXSMK RUN
REGEX4KTEST RUN
REGEXCROSSTEST RUN
REGEXMAXTEST RUN
REGEXSCRATCHTEST RUN
REGEXSCRATCHTEST RUN
```

Build using CePr compiler 0.17.6 from Unified Suite 2.5.31 (or 2.5.32):
```
python VERIFY_REPRODUCIBLE.py /path/to/extracted/unified/suite/root
```

The standalone package is a complete testable release; for an integrated library use Unified Suite v2.5.32, with `09_LIBRARIES/REGEX_v0.6.0_STABLE/REGEX.cpl.json` and MEMORY v0.1.0 dependency. Versions 0.5.0 and 0.6.0 have independent versioned library folders.

## Unified 2.5.41 CLEANUP RC4
The above standalone-package paths are historical. In this suite, the five hardware modules are in `08_RELEASE_VALIDATION/PROGRAMS/REGEX{SMK,4KTEST,CROSSTEST,MAXTEST,SCRATCHTEST}/`; REPTEST and BOUNDTEST for 0.6.0 are under this library's `REGRESSION/` directory. REGEX 0.5.0 and its seven tests are externalized. All seven retained native modules rebuilt byte-identically using the current CePr 0.17.7 compiler and the preserved REGEX/MEMORY CPLs; no new target execution is claimed.

## Unified 2.5.42 CLEANUP RC5
The seven independent modules above are historical. Current hardware test: `08_RELEASE_VALIDATION/REGEXTEST_0.1.0_STABLE/TEST/REGEXTEST.bin`, run REGEXTEST RUN. Hardware acceptance 225/225, 7/7 stages. Original source/project pairs retained in original/ of that validation directory; old binaries and packages are in RC5 addendum.
