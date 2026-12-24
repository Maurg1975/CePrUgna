# FORM 0.2.0 · API CePr

Tutte le chiamate hanno un risultato U16. ST vale zero in caso di successo. ACTION e SOURCE restituiscono direttamente un valore. ID, coordinate, larghezze, capacità e flag sono U16. BUF è U32 e VALUE è STR. Le 16 operazioni sono in [FORM 0.2.0](../09_LIBRARIES/FORM_v0.2.0/FORM.project). Il programma usa anche LISTVIEW 0.1.0, INPUT 0.1.0 e TERMINAL 0.1.1.

| Chiamata | Effetto |
|---|---|
| `FORM BEGIN_UI ST COLS ROWS` | Passa da chiusa a configurazione. Il chiamante fornisce le dimensioni effettive del profilo TERMINAL. |
| `FORM LABEL ST ID ROW COL WIDTH` | Registra una riga di sola lettura. |
| `FORM FIELD ST ID ROW COL WIDTH` | Registra un TEXTFIELD. WIDTH include i tre indicatori. |
| `FORM LIST ST ID ROW COL` | Inserisce la lista configurata con [LISTVIEW](LISTVIEW.md). |
| `FORM BUTTON ST ID ROW COL WIDTH` | Registra un pulsante. WIDTH include le due parentesi e due spazi. |
| `FORM CAPTION ST ID VALUE` | Assegna o aggiorna una LABEL o il testo di un BUTTON. |
| `FORM BIND ST ID BUF CAP` | Collega un campo a una bozza prima di START. |
| `FORM POLICY ST MODE` | Profilo 0 per più campi, 1 per campo singolo con Invio di conferma. |
| `FORM ENABLE ST ID FLAG` | 0 disabilita e 1 abilita un campo o pulsante. Se necessario sposta il focus al successivo. |
| `FORM START ST ID` | Verifica tutta la schermata, seleziona ID o il primo disponibile con ID 0, marca la vista intera da disegnare. |
| `FORM STEP ST` | Elabora l'ultimo evento già decodificato da INPUT. Azzera prima azione e sorgente. Nessuna attesa interna. |
| `FORM ACTION A` e `FORM SOURCE ID` | Leggono l'esito dell'ultimo STEP fino al successivo STEP o CLOSE. |
| `FORM FOCUS ST ID` | Assegna il focus a un controllo abilitato. Utile dopo una validazione fallita. |
| `FORM PAINT ST` | Aggiorna i controlli modificati, il colore e infine il cursore. Ripetere senza cambiamenti non genera output. |
| `FORM CLOSE ST` | Rilascia i riferimenti e ripristina colori predefiniti e cursore visibile. Il chiamante ridisegna la propria vista. Ripetibile anche dopo configurazione incompleta. |

**Stati** — Chiusa → configurazione → attiva → chiusa. START fallito lascia la configurazione senza disegnare. Una richiesta di conferma lascia la FORM attiva fino alla decisione del chiamante. Dopo un errore terminale si interrompe STEP e si tenta CLOSE, preservando il primo errore. BEGIN_UI su un'istanza occupata lascia intatta la schermata esistente. Solo chi ha aperto con successo può chiudere.

| ST locale | Significato | Reazione |
|---|---|---|
| 0 | OK | Consultare ACTION solo dopo STEP riuscito. |
| 1 / 2 | Stato errato / occupato | Fermare la chiamata corrente. |
| 3 / 4 | ID, tipo o valore errato / tabella piena | Nessuna registrazione parziale. |
| 5 / 6 | Geometria errata / buffer o testo iniziale invalido | Correggere il layout o la bozza prima del disegno. |
| 7 / 8 | Nessun focus valido / errore INPUT o TERMINAL | Rifiutare l'operazione senza perdere il focus precedente oppure uscire in caso di errore I/O. |

| ACTION | SOURCE | Interpretazione |
|---|---|---|
| 0 NONE | 0 | Nessuna azione applicativa. Può essere necessario PAINT. |
| 1 CHANGE | Campo | Bozza modificata. Ricalcolare il messaggio se necessario. |
| 2 FOCUS | Nuovo ID | Focus spostato dalla tastiera. |
| 3 ACCEPT | ID attivo | Convalida richiesta una volta. |
| 4 CANCEL | ID attivo | Scartare le bozze e chiudere. |
| 5 PRESS | Pulsante | Interpretare l'ID nella schermata. |
| 6 FULL / 7 INVALID | Campo | Evento rifiutato integralmente. Mostrare un avviso e proseguire. |

Per le azioni da 8 a 11 e la registrazione di FORM LIST vedi [LISTVIEW](LISTVIEW.md).

Gli esiti di FORM sono locali. RESOURCESAVE mantiene i suoi risultati pubblici, compreso 512 per annullamento, 262 per terminale inadeguato e 260 per errore di comunicazione. Non trasmettere direttamente ST o ACTION come codici FILE.

## Eventi e disegno

1. Il proprietario della sessione legge il profilo TERMINAL già disponibile. Esegue QUERY_UI solo se manca, in un momento sicuro. Verifica le dimensioni e prepara la schermata. Dopo START chiama PAINT.
2. Un solo ciclo EVENT AWAIT gestisce il collegamento. Errori e chiusura del collegamento hanno precedenza. Gli eventi di altri endpoint seguono il gestore del chiamante. Per INPUT eseguire DECODE una volta e passare a STEP solo gli eventi decodificati con successo, prima della lettura successiva.
3. KIND 1 gestisce comandi, KIND 10 inserisce testo. Il rilascio aggiorna lo stato di INPUT senza impartire comandi. Non filtrare KEYDOWN con KEYCHANGE. Non ricavare lettere dal codice fisico. Shift sinistro e destro valgono entrambi per Tab inverso.
4. Leggere ACTION e SOURCE una volta per evento. Se la validazione applicativa fallisce, aggiornare il messaggio, assegnare il focus al primo errore e ridisegnare. Se riesce, chiudere prima di affidare il collegamento a FILE. Nessun altro STEP durante il salvataggio. Il proprietario ripristina INPUT ai cambi di sessione se un'attesa può avere consumato un rilascio.
5. In uscita da Salva, EDITOR ripristina documento, finestra e cursore. In uscita verso la Shell ripristinare anche la visibilità. Un errore di chiusura FILE con esito incerto non autorizza una seconda pubblicazione automatica.

| Comando | Comportamento |
|---|---|
| Tab / Maiusc+Tab | Successivo o precedente abilitato, in ordine di registrazione, con ritorno ciclico. Se ne esiste uno solo il focus resta fermo. |
| ↑ / ↓ su un campo | Precedente / successivo. Su una lista queste frecce spostano la selezione. |
| Invio su un campo | Come Tab nel profilo 0. ACCEPT nel profilo 1, ammesso solo con un campo abilitato. |
| ← / →, Home / Fine | Uno scalare a sinistra o destra, inizio o fine. Ai limiti nessun cambiamento. |
| Backspace / Canc | Elimina lo scalare precedente o quello corrente se presente. |
| F2 / Esc | ACCEPT / CANCEL, indipendentemente dal campo. Nessun effetto diretto sull'archivio. |
| Invio su BUTTON | PRESS per il pulsante attivo. Gli eventi testuali sul pulsante si ignorano. Le cancellazioni distruttive di FILES mantengono il proprio consenso esplicito. |

**Validità del testo** — Memoria e limiti in byte UTF-8. Cursore e finestra sempre sul confine di uno scalare. Rifiutare UTF-8 malformato, C0, DEL, C1, CR, LF e Tab nei campi monoriga. Per evitare che il decodificatore del terminale consumi una firma iniziale, escludere anche U+FEFF nelle bozze monoriga e segnalare eventuali dati preesistenti incompatibili senza modificarli. Un evento che eccede lo spazio residuo è rifiutato per intero. Usare il confronto N ≤ CAP − 1 − USED prima dello spostamento, incluso il terminatore. Un incolla composto da più eventi è atomico per singolo evento. Il terminale Virtual usa una cella per scalare, anche per accenti combinanti. Nessuna promessa di segmentazione per grafemi.

**Geometria** — Controlli monoriga, senza intersezioni. Richiedere ROW < ROWS, COL < COLS e WIDTH ≤ COLS − 1 − COL, lasciando libera l'ultima colonna per evitare il ritorno automatico. Minimi 1 per LABEL, 4 per FIELD, 5 per BUTTON. Verificare prima delle sottrazioni. Il testo di un pulsante deve entrare per intero. Troncare le etichette lunghe al confine di scalare con tre punti se c'è spazio. Sovrascrivere con spazi l'eventuale residuo precedente.

**Cursore** — Nel rettangolo FIELD, COL ospita il segno di focus, COL+1 lo scorrimento sinistro, COL+2 il testo e COL+WIDTH−1 lo scorrimento destro. Con W = WIDTH−3, P colonna logica e L primo scalare visibile, mantenere L ≤ P < L+W. Se P < L porre L = P. Se P ≥ L+W porre L = P−W+1. Se si accorcia il testo, ridurre L fino a evitare vuoti superflui, rispettando la cella di fine testo. La colonna del cursore è COL+2+P−L. Scandire al massimo 255 byte, senza tabella di indici permanente.

**Ridisegno** — Marcare il vecchio e il nuovo controllo al cambio di focus. Per una modifica marcare solo la riga interessata e l'eventuale messaggio. Nascondere il cursore durante l'aggiornamento. Scrivere entro ciascun rettangolo, senza CLEARLINE su righe condivise. Ogni TERMINAL UTF8 trasmette al massimo 255 byte completi. Ripristinare colori e cursore una volta sola. Con focus sul pulsante usare l'evidenziazione e lasciare il cursore nascosto.

## Vincoli della versione 0.2.0

Una sessione per istanza collegata. L'applicazione possiede l'unico ciclo degli eventi. BEGIN_UI richiede un terminale configurato prima di START. Usare le dimensioni effettive. Il primo PAINT cancella lo schermo intero, i successivi aggiornano solo i controlli marcati. Il cursore in un campo resta al suo posto al ritorno del focus. Premere Invio su un pulsante produce PRESS, F2 produce ACCEPT sui campi e sui pulsanti. Con una lista attiva può confermare la riga. Per le etichette statiche si usa il colore 14 con sfondo 0 quando sono disponibili almeno 16 colori. Altrimenti restano i marcatori di focus.

Registrare fino a 16 controlli con ID univoci da 1 a 16. L'ordine di registrazione definisce l'ordine di Tab. Dopo aver raggiunto 16 elementi qualunque registrazione aggiuntiva restituisce 4. LABEL e BUTTON richiedono CAPTION. Non disabilitare le LABEL. Nel profilo 1 la combinazione di campi attivi è fissa dopo START. I pulsanti si possono abilitare e disabilitare nei due profili.

Le STR di CAPTION sono riferimenti presi in prestito. Mantenerle valide fino alla sostituzione o alla chiusura. Usare una stringa letterale o una variabile STR, mai un puntatore nullo. Per contenuto variabile aggiornare la stringa e richiamare CAPTION prima del PAINT. Il compilatore CePr 0.17.7 non dispone di array STR. KEEP_TITLE e GET_TITLE selezionano 16 riferimenti statici e il buffer di tastiera è riutilizzato per la visualizzazione in fasi distinte. Nessuna conversione non tipizzata di indirizzi.

BIND opera su un buffer BYTE modificabile, distinto dagli altri buffer e valido fino alla chiusura. CAP va da 2 a 256 compreso il terminatore NUL. Il massimo di testo è CAP meno uno. Il chiamante deve garantire la memoria effettiva dietro ciascun U32. Durante la sessione non alterare direttamente una bozza collegata. La libreria conserva internamente il numero di byte e il cursore. Esc comunica CANCEL, il chiamante conserva gli originali e scarta le bozze. Un campo disabilitato conserva il contenuto.

Dopo una uscita non locale SYSTEM/CLOSE l'OS può lasciare le globali in memoria. Il proprietario del modulo, al nuovo ingresso dalla Shell, deve inizializzare il terminale e invocare CLOSE per l'eventuale sessione interrotta. Evitare questa operazione all'interno di un dialogo o dopo un BUSY ricevuto da un altro proprietario.

## Esempio ridotto

Estratto da adattare con ST, COLS e ROWS U16 e FILENAME come ARRAY BYTE da 161 byte inizializzato a zero. Si assume che il chiamante possieda già un TERMINAL configurato e abbia ricavato le dimensioni correnti. Inserire il ciclo prima di CLOSE come indicato in [Eventi e passaggi tra viste](UI.md). Non avviare altre attese in STEP.

```text
FORM BEGIN_UI ST COLS ROWS
IF NE ST 0
    RETURN
END
FORM FIELD ST 7 5 2 40
IF EQ ST 0
    FORM BIND ST 7 FILENAME 161
END
IF EQ ST 0
    FORM POLICY ST 1
END
IF EQ ST 0
    FORM START ST 7
END
IF EQ ST 0
    FORM PAINT ST
END
; Ciclo del chiamante con EVENT AWAIT, INPUT DECODE, STEP, ACTION e SOURCE.
; Alla fine usare una variabile RC U16 distinta per conservare ST.
FORM CLOSE RC
```


Il codice di FILES mostra come gestire una bozza nel campo, convalidarla e salvare solo dopo la conferma. Vedi [FILES.cepr](../08_APPLICATIONS/FILES/FILES.cepr).
