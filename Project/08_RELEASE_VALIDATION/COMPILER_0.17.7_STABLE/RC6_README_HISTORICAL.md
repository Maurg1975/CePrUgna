# CePr Compiler v0.17.7 CONSOLIDATION RC6

Baseline: Unified Suite 2.5.39 STABLE CLEAN; il motore del compilatore è identico a TEXT RC5 (hardware PASS). RC6 identifica il pacchetto di consolidamento: il core e la sua versione interna RC5 non cambiano. Nessuna modifica a OS, FPGA, Browser Client o applicativi STABLE.

## Collaudo Tang Nano 20K

Con OS 0.15.4 e LINK attivo, caricare TEST/COMPILERTEST.bin (271917 byte, CPM6). Eseguire `COMPILERTEST RUN`. I vecchi moduli di test non sono necessari. Atteso `TOTAL 251 FAILED=0` e `COMPILERTEST COMPLETE - PASS (4/4)`. Esportare il BLOB `COMPILER_0.17.7_RC6_TEST.log` dal Browser Client. Il programma confronta codice corrente RC5 (RC6) con i riferimenti storici: 0.17.6 per COPY/FILL, RC3 per SEQ, RC4 per TEXT. 13 checkpoint sullo stesso ID, fuori dagli intervalli cronometrati. Tutte le fasi vengono eseguite, anche in caso di errore funzionale; il log finale distingue PASS/FAIL. Se FILE fallisce, la console rimane disponibile. I tempi di simulazione non sono tempi hardware.

## Verifiche eseguite

- `sim/verify_checkpoint_combined.py <suite estratta>`: 251/251 PASS, 13 commit, BLOB/console coincidenti e arena invariata, peer FILE simulato. Report COMBINED_SIM_RUN.txt e COMPILER_TEST_SIMULATED.log.
- Regressioni dirette COPY/FALLBACK/FILL/SEQ/SHARED/TEXT: 4371/4371 PASS; RC6_REGRESSION_STATUS.txt e RC6_*.log. FIXTURE/FILLFIX/SEQFIX ricompilati col core corrente producono binari identici a quelli provati.
- COMPILERTEST ricompilato indipendentemente, binario identico. Un warning PIC_NUMERIC_ADDRESS_SUSPECT già noto (costante numerica per formattazione, non puntatore).
- `node sim/verify_catalog.js <suite estratta>`: 30/30 compilazioni; 25 identiche alla baseline.
- `node sim/audit_suite.js <suite estratta>`: inventario e confronto di progetti/sorgenti, con le medesime librerie precompilate per le due versioni. È un audit di compilazione, non un rebuild di release: non sostituisce gli shim assembly di integrazione, non ricompila le dipendenze in cascata e non prova gli applicativi a runtime. I byte riportati per le librerie sono quelli del CPL JSON, non della memoria occupata a runtime. Le dipendenze sono risolte per versione e prossimità al sorgente; possibili ambiguità riportate. Vedere SUITE_AUDIT_RC6.json e SUITE_AUDIT_SUMMARY.txt.

## Riproduzione

Node.js e Python 3. `bash REBUILD.sh` o `REBUILD.bat` per i test storici e il test cumulativo. `python sim/build_combined.py` rigenera il sorgente unificato dai quattro originali con namespace distinti e logger comune. I compilatori storici restano disponibili per riprodurre i benchmark. I report RC precedenti sono storici. SHA256SUMS.txt è l'inventario (escluso se stesso).

Prima della promozione: prova hardware di COMPILERTEST, risoluzione delle eventuali anomalie dell'audit e collaudo degli eseguibili realmente modificati. Non installare automaticamente i binari ricompilati sulle applicazioni STABLE.
