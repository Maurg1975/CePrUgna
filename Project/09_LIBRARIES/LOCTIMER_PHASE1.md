TIMER corrente: il motore è nell’OS (TIMER introdotto nella 0.15.0; corrente 0.15.4); TIMER 0.1.0 resta compatibile. LOCTIMER è mantenuta per polling esplicito e vecchi OS. Vedere il documento NATIVE_TIMER nell’OS.

# LOCTIMER v0.1.0 STABLE — local clock of Tang Nano 20K

The source files, .bin, .asm and PASTE of LOCTIMER / LOCALLAB / VECTIME
are exact bytes of CePrUgna_Local_Timer_v0.1.0_STABLE (physically
accepted on Tang, 2026-11-05). The embedded physical timer register
is used without changes to Verilog, FPGA image, firmware or OS.

Commands: LOCALLAB RUN (UART or TCP) and VECTIME RUN (LINKTERM + VECTOR).
LOCALLAB: one-shot 2,000 ms, periodic 133 ms, 24 ticks, zero missed.
VECTIME: 2-second delay followed by progressive LINE drawing observed
on real Tang. The library implements cooperative timer polling; it is
NOT an OS-global, interrupt-driven scheduler. Browser TIMER remains a
separate supported LINK endpoint with its existing ABI, unchanged.

Build the module with its .project and the LOCTIMER.cpl.json import;
VECTIME also imports VECTOR.cpl.json. Do not run overlapping large modules
in the 38,000-byte memory region. The external 8 MiB SDRAM is unused.

Current RC3 location: LOCALLAB and VECTIME sources are in `../08_RELEASE_VALIDATION/PERIPHERAL_FIXTURES/`; run its build.py to recreate original binaries. The paragraph above describes the original historical package.
