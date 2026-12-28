# DEV 0.11.0 RC1 · CePrUgna Virtual

Candidata per `develop` su Unified 3.5.0. Maurizio ha confermato il funzionamento nel browser della precedente DEV 0.10.0 RC1, commit e507478. La conferma riguarda la fase 2. Questa candidata introduce la fase 3. Per l’uso vedi la [guida DEV](../../90_DOCUMENTATION/DEV.md).

## Modifiche

- **P → Tab** mostra le associazioni a pagine di sei, con nome e ID. Si può scollegare una libreria qualsiasi. L’ordine delle altre rimane invariato. U conserva la rimozione dell’ultima. Sul terminale a righe usa L nel menu P.
- **F4** al rientro nel menu principale vuoto riprende, su richiesta, gli ID e le opzioni conservati da DEV all’uscita o al caricamento. Sul terminale a righe usa R. Prima del ripristino DEV verifica tutti gli ID e i tipi con FILE. Un errore lascia il menu alle impostazioni iniziali. X in P scarta le opzioni precedenti. Il riavvio della VM o lo scaricamento di DEV termina la possibilità di ripresa.
- In caso di conflitto **Use resident** interroga la Shell per conoscere i comandi correnti. **Replace with #ID** chiede conferma, verifica i dati della risorsa e attende l’esito di UNLOAD e il prompt prima di ripetere LOAD. Dopo UNLOAD la copia residente può andare persa anche se il secondo caricamento fallisce. **Run** richiede una firma RUN senza argomenti e una scelta esplicita.

## Modulo e costo

Il modulo autonomo, la copia in WEB e quella nel client coincidono. DEV.bin occupa 253.442 byte, 5.028 in più della 0.10.0 RC1. SHA-256 `e72f34435d9eeed25c2bd1067dd5170434d44c5917fece8e99cf75f78e5de178`.

Il modulo tiene due elenchi di 60 ID U32 (480 byte complessivi), un buffer riutilizzabile da 163 byte e 20 byte di indici e opzioni prima dell’allineamento. Al comando B invia le opzioni e gli ID in ordine a BUILD 0.4.0. La ripresa verifica fino a 62 riferimenti tramite LINK. Il client conserva i byte della build in conflitto per il confronto fino alla decisione o al successivo comando. L’archivio, il protocollo LINK, le librerie, l’OS e il salvataggio condiviso di EDITOR sono invariati.

## Collaudo

- Modulo autonomo caricato dalla Shell nella VM prima dell’integrazione. Verificati scollegamento centrale, U, ripresa dopo Q e dopo LOAD, progetto con libreria e `PROVA RUN` con risultato 42.
- Client integrato da disco in Chromium con Playwright e profili temporanei. Il test DEV controlla anche sette librerie omonime, cambio pagina, ID duplicato, compilazione con la libreria rimasta, ripresa con ID mancante, due build diverse dello stesso modulo, annullamento della sostituzione, comandi del residente ed esecuzione della build selezionata senza ricompilare.
- Da tastiera verificati Tab e F4, il rifiuto della ripresa dopo un cambio di tipo e il blocco prima di UNLOAD se il tipo del modulo è cambiato. Una build con il solo comando SHOW ha presentato la firma senza proporre Run. Su una copia temporanea con terminale simulato 80 × 21 verificati L, R e il ripristino di modalità e prodotto.
- Aprendo i due ZIP nello stesso percorso e profilo temporaneo, l’archivio della 0.10.0 RC1 ha conservato ID, nomi, tipi e contenuti con la 0.11.0 RC1. SALUTO è stato eseguito dalla build precedente. Provati anche HELLO, il primo F2 con descrizione e soggetti prima del nome e la riapertura da FILES.
- Ricompilazione esatta, 30 esempi, 116 confronti tra DEV e CLI e 28 test del catalogo API superati.
- Da Project esegui `python3 REBUILD_CRM.py`, `node 08_RELEASE_VALIDATION/test_toolchain.js` e `node 08_RELEASE_VALIDATION/compare.js`. Per il catalogo usa `python3 -B 02_TOOLCHAIN/API_CATALOG/test_api_catalog.py`. Per il browser usa `python3 11_BUILD/port/test.py` e `python3 11_BUILD/port/test_dev.py` con e senza `--ram`.

Il collaudo riguarda la VM. Restano da verificare il tablet fisico e la Tang Nano 20K. Nessuna promozione a stabile. Manifest e checksum descrivono ancora la distribuzione stabile. Come sul commit iniziale e507478, `python3 -B VERIFY.py` segnala la differenza di CePrUgna.html.
