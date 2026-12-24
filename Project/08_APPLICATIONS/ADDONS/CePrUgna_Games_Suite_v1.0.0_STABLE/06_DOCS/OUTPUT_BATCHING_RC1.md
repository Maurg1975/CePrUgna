# Buffered grid output — v0.8.1 RC1

The CePr compiler already batches the bytes of each individual `WRITE` or `PRINT`. It is not permitted to merge independent source-language statements implicitly. Existing games used a `WRITE` per piece/cell and separator, creating massive LINK framing overhead. This release explicitly builds each board row in a local `ARRAY ROWBUF BYTE <n> 0`, inserts display bytes and LF, terminates with a NUL, then executes a single `WRITE ROWBUF`.

No changes to GRID, rules, AI, Base ABI, sdk, compiler, LINK, TERMINAL, Browser Client, OS or firmware. Same UI and output in RAW and LINK.

### ISA test evidence

See `../05_TESTS/COMPARISON_RC1.json`. Recorded initial board frame reductions: REVERSI 166→22; CHESS 178→18; NAVAL 248→28; SUDOKU 205→25; FOUR 99→15; TRIS 30→12; DAMA 174→30; CHECKERS 174→30. Output compared byte-for-byte, including whitespace and prompts. Dama and checkers official layouts also compared identically. These are **not** full-game or physical hardware tests for the seven newly updated candidates.

### Memory-limited variants

Brazilian, Russian and International games currently exceed or nearly exceed the target's available module memory when including the buffered code. The largest baseline modules already fail to load in OS v0.13.2 ISA emulator. Unverified candidates are quarantined under `08_EXPERIMENTAL`. The original v0.8.0 STABLE app folders remain current; memory optimization is a separate task. In particular, moving metadata does not solve out-of-bounds execution and is not a safe workaround.

### Browser launchers

`04_BROWSER` files are retained byte-identically as historical snapshots. They are not substitutes for loading candidate PASTE through Browser Client v0.6.6 STABLE.
