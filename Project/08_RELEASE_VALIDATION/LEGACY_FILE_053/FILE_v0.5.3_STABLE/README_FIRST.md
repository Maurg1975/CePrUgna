# CePrUgna FILE library v0.5.3 STABLE

Promoted from FILE Catalog v0.1.0 RC1 accepted on Tang Nano 20K, native `CATALOGBOUNDARYTEST PASS` on 2026-11-23.

Public interface and LINK opcodes 1..27 unchanged relative to FILE 0.5.1; RENAME supports 160 UTF-8 bytes; metadata keys max 96 and values max 128 UTF-8 bytes. Existing .cepr/.asm/.cpl.json/.project source artifacts are byte-identical to accepted RC1.

Compile CePr applications against `FILE.cpl.json`; existing compiled apps may keep their previous version 0.5.1 dependency. `subjects` is browser-only and has no native LINK operations yet. See the top-level README and Tests/Hardware.
