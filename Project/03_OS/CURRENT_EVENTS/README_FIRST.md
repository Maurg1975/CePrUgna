# CePrUgna OS 0.16.0 STABLE
Integrated stable OS release based on Unified 2.5.42 STABLE CLEAN, OS 0.15.4 STABLE.
Only OS image changed. ABI 0.12, CPM5/CPM6, LINK v1, FPGA, Browser Client and FILE service unchanged. Integrated into Unified 2.5.43 OS INTEGRATION RC1; original standalone release remains unchanged.

## Tang Nano 20K
1. Export a backup of the FILE database (precaution); record currently loaded modules. Updating the resident OS requires a fresh start, not LOAD as a CPM module.
2. Use the same OS-loading procedure as for 0.15.4, selecting `02_TARGET/CePrUgna_OS_Shell_v0.16.0_DYNAMIC_REGISTRY_RC1.bin`. No FPGA reflash is required. Check `ABOUT` for `CePrUgna OS 0.16.0 DYNREG RC1`.
3. With a freshly loaded OS, load the twenty small modules in `10_HARDWARE_TEST/` via the normal Browser Client LINK DATA module loader. Each has RUN and PING; 20 modules = 40 dynamic commands. All must report LOADED.
4. `HELP`; `R0001 RUN`; `R0017 PING`; `R0020 RUN`. Expect `REGISTRY RUN PASS` or `REGISTRY PING PASS`.
5. `UNLOAD R0002`, `UNLOAD R0010`, `UNLOAD R0019`; repeat the remaining commands and reload those three modules. `HELP` must list all 40 commands again. Unload remaining test modules as desired.
6. Optional: normal FILES -> EDITOR -> FILES and DEV EDIT -> BUILD smoke with other modules still present. Test modules do not access FILE or any persistent data. Rollback: use the original Unified 2.5.42 STABLE or restore it from the 2.5.43 RC1 Archive Pool addendum.

## Build / verify
`python 03_TOOLS/build_os.py --check`
`python 03_TOOLS/verify_native_release.py`
`python 10_HARDWARE_TEST/build_fixtures.py` (Node.js required)
`python 04_TESTS/test_dynamic_registry.py` (ISA model, may take time)
`python 04_TESTS/test_app2_expanded_registry.py` (simulated FILE provider)
See `05_DOCS/DYNAMIC_REGISTRY_RC1.md` and `04_TESTS/evidence/`. Other documentation and managed module fixtures are inherited from 0.15.4 and describe their original versions; previous validation reports are not evidence of RC1 acceptance. The RC1 image was accepted on Tang Nano 20K on 2026-11-25 and promoted without functional changes. The RC1 image filename and banner are intentional. See `05_DOCS/HARDWARE_ACCEPTANCE_0.16.0.md`.

Integration: test fixture builders use the central toolchain and APP2/TERMDEMO regressions read the canonical application binaries; all seven removed copies were identical. No change to OS image, source, symbols or ABI.
