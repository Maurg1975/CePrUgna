# CePr Compiler 0.17.7 STABLE — Unified validation subset

Current hardware test: `TEST/COMPILERTEST.bin`, `COMPILERTEST RUN`; accepted 251/251, four stages, original `COMPILER_0.17.7_RC6_TEST.log`. The binary, source and accepted compiler are unchanged.

`REBUILD.sh` / `REBUILD.bat` regenerate the complete differential fixtures and four individual hardware programs as well as the cumulative program. Run in a disposable copy, because generated outputs modify the inventory. The individual program sources and all replay toolchains remain present. The four individual executables, assembly, SDK projects and load instructions are archived; their original hashes are in `../VALIDATION_CLEANUP_RC9.json`. Direct ISA regression scripts and checkpoint simulators remain; individual checkpoint simulators require the full rebuild first. Historical complete standalone compiler release remains available in `CePrUgna_Compiler_v0.17.7_STABLE.zip` or by restoring RC8 from the RC9 addendum.

The 30 uncompleted historical audit jobs are documented in RC6_README_HISTORICAL.md and SUITE_AUDIT_SUMMARY.txt. For historical audit/replay using old suite paths, use the corresponding baseline. The local SHA256SUMS describes this integrated subset, not the original standalone archive.

2.5.42 RC1: checkpoint scripts use the central current OS harness (same emulator, LINK protocol and loader bytes); acceptance logs and binaries unchanged.
