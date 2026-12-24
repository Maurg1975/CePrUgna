# Dynamic Memory — OS documentation (Unified v2.5.21 RC9)

The normative historical **Dynamic Memory ABI v0.1** specification is preserved
byte-for-byte in `CePrUgna_Dynamic_Memory_ABI_v0.1_STABLE_SPEC.txt`.
It describes the `DMA1` discovery signature and gateways for arena allocation,
marks, release, reset and fixed-block pools. It originally documented the
Dynamic Memory v0.3.0 STABLE context; it is **not** a newly revised ABI.

Current OS source: `../../01_SOURCE/CePrUgna_OS_Shell_v0.15.2_STABLE.asm`
(from this `MEMORY/` directory: use `../../01_SOURCE/`).
The current source contains `DMA1` and the memory gateway definitions; consult
`../CePrUgna_Platform_Memory_ABI_CPM1_0.1.txt` and
`../SDRAM_STACK_IMPLEMENTATION_RC_ORIGIN.md` for memory platform context.

The previous `07_DYNAMIC_MEMORY/README_FIRST.txt` described OS 0.13.3 and
Complete 2.1.0; its precise RC8 bytes are preserved at
`90_DOCUMENTATION/HISTORY/DYNAMIC_MEMORY/README_Complete_2.1.0_REFERENCE.txt`
(path relative to the Unified suite root).
Restoration of the original Development STABLE tree is supported by
`RESTORE_SUITE_2521.py` at the Unified suite root.
