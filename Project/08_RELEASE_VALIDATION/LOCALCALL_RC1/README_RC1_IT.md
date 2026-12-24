# CePr 0.17.6 LOCALCALL RC1

Questa è una Development Suite 2.5.16 con compilatore sperimentale 0.17.6. Non sostituisce la STABLE.

- Windows: `RUN_LOCALCALL_RC1_WINDOWS.bat`.
- Linux/macOS: `./RUN_LOCALCALL_RC1_LINUX_MAC.sh`.
- Editor: `START_EDITOR.html`; la versione deve indicare `LOCALCALL RC1`.
- Esempi d'uso: `FEED X X` invece di `CALL X FEED X`; `FINISH RESULT` invece di `CALL RESULT FINISH`.
- Hardware: carica `the module rebuilt from 08_RELEASE_VALIDATION/COMPILER_PRIMITIVES/LOCALCALLTEST.cepr (historical instructions)` tramite `LOAD MODULE FILE` ed esegui `LOCALCALLTEST RUN`; atteso `TOTAL 12 PASSED, 0 FAILED, FIRSTFAIL=0`.
- Il compilatore STABLE 0.17.5 è conservato e nessun file OS/FPGA è cambiato.

Eseguire in CePrBench v1.2.1 il replay separato per verificare tutti i 675 casi.
