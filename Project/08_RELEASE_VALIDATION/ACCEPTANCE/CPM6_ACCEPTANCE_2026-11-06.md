# CPM6 native physical acceptance — 2026-11-06

Source: CPM6 Tang Test Kit RC1 with Browser Client 0.6.15 CPM6 RC1 and OS CPM6 Native RC1.
User confirmed that the kit **works**, and then clarified that pre-existing games were **loaded, started and used**, not merely transferred.
The record does not identify which transports were used, which games, or an exhaustive stress matrix. This is a targeted, real-device functional acceptance; release 2.2.0 ZIP was repackaged afterwards and has not been retested on hardware.

In the new release the active OS image is byte-identical to the accepted RC1; Browser changes from the accepted RC1 are only visible version strings, no transfer/keyboard/render/audio logic changes. CPU ISA 3.0, firmware, SDRAM hardware and games unchanged.

Limitation: automatic far-PIC generation remains pending in assembler/CePr; the 128 KiB proof uses explicit far-jump sequences. The `ALLOC` U16 per-call limit remains. `UNLOAD` remains LIFO.
