# OS 0.16.0 — hardware acceptance and stable promotion

2026-11-25 — Tang Nano 20K, user-reported acceptance.

- The screenshots in `../04_TESTS/evidence/hardware/` show successful LOAD of R0018–R0020 (two commands each), R0001 RUN, R0017 PING, R0020 RUN, arbitrary UNLOAD of R0002/R0010/R0019, and R0020 PING afterward. HELP after reload shows both commands for the three restored modules. Together with the test procedure this confirms growth beyond the old 16 module / 32 command limits.
- The user subsequently confirmed the requested integrated application checks (FILES, EDITOR and DEV) with the expanded registry: “funzionano”. No individual application trace was supplied for that confirmation.
- The original accepted RC1 image, source, symbol map, tools and test fixtures remain byte-for-byte unchanged. Internal RC1 labels and filenames are intentionally retained. The RC1 design documents and test reports are preserved as historical evidence.
- The full recovery of expanded registry storage, 70 concurrent modules and allocation failure rollback were previously verified in the emulator, not separately instrumented on hardware. The 1024 module / 2048 command implementation ceilings remain untested at their maxima. Registry growth requires contiguous space at high-water.
- This final packaging is not a separate hardware run. Unified Suite 2.5.42 STABLE CLEAN is not modified.
