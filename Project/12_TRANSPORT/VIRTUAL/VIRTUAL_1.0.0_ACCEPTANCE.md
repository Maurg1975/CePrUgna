# CePrUgna Virtual v1.0.0 STABLE — VIRTUAL VERIFIED

Promozione: 2026-12-05. Baseline funzionale: 1.0.0 RC2, immutata.

## Evidenza di accettazione (dichiarata dall'utente, non log acquisiti)
- PC RC1: tutti i test richiesti superati; nessuna differenza significativa di velocità percepita rispetto alla Tang Nano.
- Smartphone HTTP FIX2: tutti i test richiesti superati, inclusi EDITOR, persistenza, grafica, giochi e riproduzione MusicDemo.
- Smartphone HTTPS RC2: conferma esplicita «funziona tutto» e checklist 11/11 selezionata: HTTPS senza avvisi; Offline runtime ready; avvio/HELLO; EDITOR/F2; EXPORT DATABASE; installazione Home se disponibile; modalità aereo con Wi-Fi spento; riapertura senza rete; HELLO offline; riapertura documento tramite FILES; MusicDemo offline.
- Modello, OS e versione browser non dichiarati; installazione Home è una voce condizionale. Nessuna certificazione iOS o universale.

## Verifiche di promozione
- Manifest SHA256 e CRC ZIP dei tre archivi RC2; web mobile identico a WEB ONLY.
- Rieseguiti: 2048 confronti ISA (256 codifiche), boot con stato CPU/UART/3 hash RAM identici, debugger; cache PWA simulata (79 asset); test audio touch e UI touch simulati: PASS.
- Le altre regressioni RC2 sono evidenze storiche in evidence/, non rieseguite oggi. Browser reale verificato dall'utente; il precedente blocco Chromium nell'ambiente automatico rimane una limitazione documentata, non un test PASS.

## Politica di rilascio
- Nessuna modifica runtime: tutti i file browser/ e web/ restano byte per byte uguali; WEB ONLY identico nei contenuti alla RC2. Anche titoli RC2, stringhe di versione, launcher e revisione della cache restano invariati intenzionalmente. STABLE è lo stato di accettazione del pacchetto, non una nuova build. Non svuotare cache o IndexedDB per aggiornare.
- VIRTUAL VERIFIED, non una nuova certificazione HARDWARE VERIFIED. BREAK, IRQ timer e timing RTL incompleti; RAM non persistente; usare SEND LINE per i prompt touch, SEND TEXT per editing. L'errore 401 con sequenza ENTER touch non è risolto a livello OS. Test giochi non esaustivi. Python backend alternativo con evidenze automatiche precedenti, non certificato dal collaudo reale JS.
- Distribuzione privata; nessuna autorizzazione alla pubblicazione implicita. Verificare titolarità, licenze e proprietà intellettuale prima di rendere pubblico. Le suite originali restano immutate; integrazione Unified separata.
- Dopo il collaudo HTTPS locale: esportare risorse utili, arrestare il server, rimuovere soltanto la CA temporanea installata e cancellare tls-local/ dal PC. Non cancellare i dati del sito.
