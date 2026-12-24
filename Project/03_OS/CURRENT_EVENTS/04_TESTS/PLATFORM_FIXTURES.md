# Synthetic platform fixtures (RC4)

From suite root: `python 03_OS/CURRENT_EVENTS/04_TESTS/build_platform_fixtures.py` and `python 03_OS/CURRENT_EVENTS/04_TESTS/test_platform_fixtures.py`.

- CONSOLEFIX: blocking console input, parsing, repeated execution, normal return, close and overrun abort, DATA CRC rejection and interrupted LOAD.
- LARGEFIX: 37,830-byte initialized module, at least as large as the removed INTERNATIONALGAME fixture (37,764 bytes); checks sampled data in both banks and writable tail.
- Current OS 0.15.4 on simulated CPM1 SDRAM, both UART and TCP. Stack canary, fault flag, module registry and native timer queue checks. Separate native TIMER tests retain timer coverage.
- GAMEPADLAB remains a peripheral diagnostic, not a game.
- The original game-based tests, all five game binaries and their source files are preserved in the RC4 rollback supplement. Game-specific rules, AI, gameplay duration, and PROOFALL checks are **not** replaced by the synthetic tests; those belong to game integration validation, obtainable by restoring RC3. Games Suite 1.0.0 remains unchanged. Full historical validate_flows.py was adapted for the new fixtures; unrelated flow cases have not been fully requalified here.
- MODULE_IO_AUDIT and VALIDATION_REPORT are historical records, not live fixture lists.
