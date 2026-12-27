# DEV 0.10.0 RC1 · CePrUgna Virtual

Candidata per il branch develop, basata su Unified 3.5.0 e DEV 0.9.0 RC1. Vedi la [guida DEV](../../90_DOCUMENTATION/DEV.md). Il salvataggio condiviso di EDITOR, il protocollo LINK, BUILD 0.4.0 e lo schema dell’archivio restano invariati.

## Modifiche

- Tab apre tutti i sorgenti. C e S mantengono i filtri. E e B senza selezione proseguono dopo la scelta della risorsa. DEV EDIT e DEV BUILD usano lo stesso elenco.
- Nel menu P, la scelta del progetto privilegia i nomi con `.project` o `.sdk-project` secondo la modalità. F mostra anche gli altri testi. DEV conserva il nome e l’ID del progetto attivo.
- M e O aprono elenchi numerati. Il menu O filtra i prodotti per modalità. Il compilatore verifica la disponibilità effettiva, per esempio Paste richiede CPM5. Se la nuova modalità esclude il prodotto corrente, DEV segnala il ritorno ad Auto.
- Il client mostra le opzioni offerte dal menu nativo. Un tocco invia scorciatoia e conferma in un unico evento. La selezione di una risorsa richiede ancora Invio. Il pannello distingue il risultato salvato in archivio dai file scaricabili sul dispositivo.

## Modulo

La build autonoma e le copie in WEB e nel client HTML coincidono. DEV.bin occupa 248.414 byte, 3.329 in più della 0.9.0 RC1. SHA-256 `08056168d2d99322b80c54d7ad27a3a9514cbac68d974cf2fe382e384d438b21`.

DEV riusa RESOURCESELECT e ACTIONMENU. La stessa routine genera le voci per il menu e il terminale a righe. I nuovi dati globali sono un buffer da 161 byte per il nome del progetto e un indicatore U16 per il terminale a righe. I nomi si leggono alla selezione e possono essere abbreviati sullo schermo. Il riferimento rimane l’ID completo.

## Collaudo virtuale

- Modulo autonomo caricato nella VM prima dell’integrazione. Provati selettore comune, compilazione, cambio modalità, scelta del prodotto, progetto, editor e DEV BUILD.
- Client integrato eseguito da disco in Chromium con Playwright e profili temporanei. Provati i comandi touch, i sei menu di prodotto, l’annullamento, i filtri dei progetti, le scelte della Shell, il caricamento rapido, CPM5 e CPM6, le build omonime, il conflitto con un modulo residente e il caricamento da IndexedDB dopo riavvio.
- In una copia temporanea del client con profilo simulato a 80 colonne e 21 righe, verificati i menu testuali M e O, il ritorno ad Auto e l’uscita con Q.
- Da tastiera verificati Tab, lettere, numeri, frecce, Invio ed Esc. Compilato un workspace salvando l’assembly, poi il CPM5 da DEV BUILD. L ha escluso l’assembly dal caricamento.
- HELLO, primo F2 con descrizione e soggetti prima del nome, riapertura da FILES, nuova revisione, DEV LOAD e PROVA con la libreria DOPPIO. PROVA RUN ha restituito 42.
- Per ripetere i controlli automatici da Project esegui `python3 REBUILD_CRM.py`, `node 08_RELEASE_VALIDATION/test_toolchain.js` e `node 08_RELEASE_VALIDATION/compare.js`. Esegui `python3 11_BUILD/port/test.py` e `python3 11_BUILD/port/test_dev.py` con e senza `--ram`.

Il collaudo riguarda la VM. Restano da verificare il terminale ridotto su dispositivo, il tablet fisico e la Tang Nano 20K. Nessuna promozione a stabile. Manifest e checksum della distribuzione originale sono conservati. Come sul commit iniziale 9b6888b, `python3 -B VERIFY.py` segnala la differenza di CePrUgna.html rispetto alla stabile.
