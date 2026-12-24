# STACK GUARD RC1 — CePrUgna 2.2.5

This experimental compiler release must be paired with **OS v0.14.1 SDRAM STACK RC1** (included as a separate ZIP under `01_PLATFORM`). **Do not** run checked binaries under OS v0.14.0: they require ABI 0.10 and will be refused.

Hardware sequence using existing Browser 0.7.0 (unchanged): BOOT OS from the bundled OS ZIP; enter LINK SHELL; use LOAD MODULE FILE with `ARGSTACK.bin` → `ARGSTACK RUN` → expected `STACK ARGUMENTS OK` → `UNLOAD ARGSTACK`. Then `STACKDEEP.bin` → `STACKDEEP RUN` → expected `STACK 128K RECURSION OK` → `UNLOAD STACKDEEP`. The latter uses around 120 KiB of SDRAM stack.

**Optional overflow test last:** load `STACKOVER.bin`, run `STACKOVER RUN`, expect `ERR STACK OVERFLOW: MODULE ABORTED`; further module commands intentionally blocked until reboot; `HELP` and `UNLOAD` remain available. Do not use for ordinary work; cold-reboot the OS after this test.

The Shell keeps its 4 KiB BRAM stack. CPM1 Tang SDRAM layout reserves top 128 KiB for the active module plus a 4 KiB unallocated gap. Remaining module/arena memory **8,060 KiB**. The gap is *not* a hardware guard page. Handwritten assembly and old M5 modules have no automatic per-frame check, so arbitrary stack writes cannot be prevented without memory protection. Existing M5 / 30 catalog examples and FPGA firmware are unchanged.

For a verified code+emulator test, unpack the OS ZIP and run `python3 04_TESTS/test_stack_cpm1.py`. This is not hardware timing validation.
