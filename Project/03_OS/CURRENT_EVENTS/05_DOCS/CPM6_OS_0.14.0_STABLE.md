# CePrUgna OS 0.14.0 STABLE — CPM6 Native

Promoted 2026-11-06 from the CPM6 Native RC1 tested by the user on the physical Tang Nano 20K (CPM6 load/run and existing games loaded and used). The assembled OS **binary is byte-for-byte identical** to that RC1; only packaging, filenames, and this documentation are updated. No ISA3/FPGA/SDRAM changes.

- Boot `CePrUgna_OS_Shell_v0.14.0_STABLE.bin` using the standard Browser Client BOOT OS command.
- CPM6 direct binary upload through LINK DATA with U32 offsets; M5 compatible.
- PIC128 is silent and returns to prompt; `HELP` shows `PIC128 RUN`; `UNLOAD PIC128` supported.
- `UNLOAD` remains LIFO, `ALLOC` per-call and CePr language array/object limits remain U16.
- No automatic distant-branch generation in assembler or CePr compiler yet; large PIC examples use explicit sequences.
- Raw HEX LOAD for large CPM6 is not supported; use the Browser's `LOAD MODULE FILE` via LINK.
- Physical testing here is user-reported functional acceptance, **not** UART/TCP exhaustive or timing/electrical certification.

Rebuild/verify: `python 03_TOOLS/build_os.py --check`.
Selected native emulator tests from `04_TESTS`: `test_cpm6_native.py`, `test_link_full_cpm6.py`, `test_link_tcp_full.py`, `test_mixed_full.py`.

SHA256 of the accepted OS RC binary: `6004dc2ce779c5efe87049b6b6f5cc1f3e0803da9b483d603bfd2113026d03a9`.
