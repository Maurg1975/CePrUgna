# CePrUgna Development Suite v2.2.5 — STACK GUARD RC1

**Experimental, not yet physically validated.** This builds on Development 2.2.4 A1 BRIDGE RC1 and preserves ISA 3.0, RTL, SDRAM firmware and Browser 0.7.0. The physically accepted OS 0.14.0 and Complete Suite 2.2.0 STABLE are not replaced.

## Changes

- Introduce companion **OS 0.14.1 RC1** as a separately bootable ZIP under `01_PLATFORM`. Shell A3/stack stays in BRAM; executing module commands switch to 128 KiB SDRAM stack. A 4 KiB unallocated quiet gap separates top stack from the module arena. **8060 KiB** available below the reserved 132 KiB. Return and BREAK restore BRAM A3.
- New ABI 0.10 non-returning `ABI_STACK_ABORT` gateway at `0x00010114`, old gateway addresses preserved. On overflow the OS aborts current command and latches a module fault; `HELP` and `UNLOAD` still work; reboot is needed before further module commands.
- CePr CPM6 compiler emits a preflight for function frames with nonzero size, without corrupting A0, A1 and R0, and marks these modules ABI 0.10. OS 0.14.0 cannot run such modules and should reject the ABI requirement. Existing M5 modules and code generation stay unchanged.
- Added `ARGSTACK`, `STACKDEEP` (about 120 KiB recursion) and `STACKOVER` examples and reproducible OS emulation tests. Previous `A1` far-call bridge is preserved.

## Caveats

This protects **compiler-generated CePr CPM6 function frames**, not arbitrary handwritten assembly or unchecked legacy modules. The 4 KiB software gap is *not* an MMU/MPU guard page and may be bypassed by unsafe writes. Temporary stack use in manually written programs remains unchecked. SDRAM latency may reduce speed compared with BRAM; real hardware testing is pending. Not multitasking; module stack is shared serially across commands.

## Validation

- Compiled OS bin 25,454 bytes and exact rebuild SHA256 check.
- Original ISA 3.0 CPU emulation: legacy M5 command + SDRAM stack; six deep recursive frames (~120 KiB); A0/A1/R0 two-U32 argument preservation; intentional ~160 KiB overflow caught before frame write, Shell responsive; BREAK canary recovery; ABI10 rejected without compatible CPM1 SDRAM.
- Native M5+CPM6 loader regressions, 25 U32 tests and 18 CPM6 rejection cases.
- Development assembler: 37 valid and 27 rejected range guard cases, 30 existing examples and 9 LAB bit-for-bit unchanged; CPM6 compiler and A1 bridge regression.

## Hardware test

Read `06_EXAMPLES/CPM6_STACK_128K_RC1/README_FIRST.md`. Use the new OS 0.14.1 RC1, not the original 0.14.0 OS. Run `ARGSTACK`, then `STACKDEEP`; only if desired run `STACKOVER` last and reboot.
