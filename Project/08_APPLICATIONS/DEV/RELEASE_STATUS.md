# DEV 0.9.0 RC1 · CePrUgna Virtual

Candidata per il branch develop, basata su Unified 3.5.0. Per l’uso consulta la [guida DEV](../../90_DOCUMENTATION/DEV.md). Il salvataggio di EDITOR, il protocollo LINK, BUILD 0.4.0 e lo schema dell’archivio restano invariati.

## Modulo

La build autonoma e le copie in WEB e nel client HTML coincidono. DEV.bin occupa 245.085 byte, 1.297 in più della 0.8.0. SHA-256 `6198aa607afde12c085109a6f18c36e4e64cedfd0e2a67129e0c4dc0544803a9`.

DEV conserva l’ID del sorgente compilato, un indicatore di modifica delle opzioni e un buffer da 161 byte per leggere il nome con FILE 0.6.1 alla selezione. Il menu mostra un prefisso del nome e l’ID completo. A e il percorso alternativo di L riusano RESOURCESELECT e BUILD QUEUE_LOAD. Solo l’ID scelto passa al servizio di caricamento. Non viene creata una nuova risorsa.

## Collaudo virtuale

- Modulo autonomo caricato dalla Shell nella VM della 3.5.0. Verificati archivio vuoto, cambio del sorgente, errore di compilazione e avvio di SALUTO da archivio.
- Client integrato eseguito da disco in Chromium con Playwright e profili temporanei. Provati CPM5 e CPM6, annullamento, cambio opzioni, build omonime, conflitto con un modulo residente e caricamento dopo riavvio con IndexedDB. In modalità RAM il riavvio svuota l’archivio.
- Controlli aggiuntivi su HELLO, primo F2 con descrizione e soggetti prima del nome, riapertura da FILES, nuova revisione, comando DEV LOAD e PROVA con la libreria DOPPIO. PROVA RUN ha restituito 42.
- Per ripetere i controlli automatici da Project esegui `python3 REBUILD_CRM.py`, `node 08_RELEASE_VALIDATION/test_toolchain.js` e `node 08_RELEASE_VALIDATION/compare.js`. Esegui `python3 11_BUILD/port/test.py` e `python3 11_BUILD/port/test_dev.py` con e senza `--ram`.

Il collaudo riguarda la VM. Restano da verificare il terminale ridotto su dispositivo, il tablet fisico e la Tang Nano 20K. Nessuna promozione a stabile. I checksum della distribuzione originale sono conservati. Sul commit di partenza a2536fb VERIFY.py segnalava già una differenza in README.md.
