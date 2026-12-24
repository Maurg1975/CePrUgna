# TIMER nativo — riferimento corrente

Avvia OS 0.15.4 STABLE con il Browser Client corrente. Carica `TIMEROSLAB.bin` e lancia `TIMEROSLAB RUN` in LINK: one-shot, 22 tick e `TIMEROSLAB END`. Prova `TIMEROSLAB LEAVE` seguito da `RUN` per verificare il cleanup; ESC interrompe RUN.

Per la prova RAW, carica `TIMERRAW.bin`, torna a RAW ed esegui `TIMERRAW RUN`: attesa hardware senza LINK, atteso `TIMER RAW OK`. Non legge ESC.

`python 03_OS/CURRENT_EVENTS/09_NATIVE_TIMER/build_probes.py --check` verifica gli artefatti con il compilatore OS e la libreria locale di riferimento. Non sostituire i binari accettati senza collaudo. Le fixture in 04_TESTS sono mantenute per l'autonomia delle regressioni OS. Il vecchio TIMERLAB rimane in legacy/. La precedente documentazione e la copia 06_EXAMPLES/NATIVE_TIMER_STABLE sono recuperabili dall'addendum RC7.
