# Interfacce CePr nella Unified 3.7.0 STABLE

## Quale componente possiede la schermata?

**FORM è il contenitore principale** di una schermata a controlli. Gestisce geometria, focus, cursore del campo e ridisegno. Una lista partecipa al ciclo Tab come un controllo. Un solo proprietario gestisce gli eventi. Si chiude la FORM corrente prima di aprire un’altra vista che ne richieda una. L’applicazione conserva ID, filtro, ordine e punto di ritorno.

| Compito | Componente |
|---|---|
| Modificare un documento | TEXTINPUT 0.4.0 gestisce testo e posizione logica. EDITOR rende visibili testo e cursore nel terminale. |
| Inserire o convalidare un campo | [FORM](FORM.md) aggiorna la bozza. Il chiamante verifica i vincoli, imposta il focus in caso di errore e decide se scrivere. |
| Selezionare una riga di una pagina | [LISTVIEW](LISTVIEW.md) usa un ID U32 per la risorsa. FORM SOURCE identifica il controllo U16. Il chiamante fornisce la nuova pagina. |
| Scegliere o confermare | ACTIONMENU per i comandi e [DIALOG](DIALOG.md) per conferme e lettura estesa. |
| Trovare una risorsa e leggere la scheda | [RESOURCESELECT](RESOURCESELECT.md) conserva la navigazione. [RESOURCEINFO](RESOURCEINFO.md) espone le azioni consentite dal chiamante. |
| Salvare e gestire le revisioni | [EDITOR e RESOURCESAVE](RSAVE.md) distinguono revisione e copia indipendente. |
| Compilare e collegare | [DEV](DEV.md) usa RESOURCESELECT per gli ID e [BUILD](../09_LIBRARIES/BUILD_v0.4.0/README.md) per compilazione e LOAD. |

## Eventi e passaggi tra viste

1. Recupera il profilo dopo aver acquisito il terminale. Se necessario usa `TERMINAL QUERY_UI ST`. Per aprire un documento da BROWSE riutilizza il profilo disponibile per evitare una nuova interrogazione durante il passaggio.
2. A ogni iterazione chiama `TERMINAL POLL_UI LEN EVENTS 255`. Con LEN uguale a 256 attendi un evento con `EVENT AWAIT EVENTS 255 EP OP LEN IO`. Altrimenti ricava EP e OP con UI_ENDPOINT e UI_OPCODE. Gestisci gli errori e SYSTEM/CLOSE prima di elaborare i tasti.
3. Decodifica ciascun evento di input una sola volta con INPUT DECODE. Inoltralo alla vista attiva. ACTIONMENU STEP chiama già FORM STEP quando necessario. Il tasto che chiude una vista è consumato.
4. Per una FORM leggi ACTION e SOURCE, valida e richiama PAINT sui cambiamenti. Evita richieste FILE ad ogni battuta. Annullando, scarta la bozza e ripristina la selezione.
5. Rilascia solo la sessione che hai aperto. Dopo una scrittura ricarica i dati della scheda e riallinea l’elenco all’ID risultante. Per un ritorno senza scritture usa RESUME dove previsto.

## ACTIONMENU 0.1.0

| Chiamata | Effetto |
|---|---|
| `ACTIONMENU OPEN_UI ST COLS ROWS DIRECT` | Prepara il menu. Con DIRECT a 0 una lettera evidenzia e Invio conferma. Con 1 la scorciatoia esegue subito. |
| `ACTIONMENU ITEM KEY LABEL` | Registra un comando con scorciatoia ASCII e testo STR. |
| `ACTIONMENU START ST ROW` | Mostra il menu alla riga indicata, partendo da zero. |
| `ACTIONMENU STEP CMD` | Restituisce 0 in attesa, il codice ASCII della scelta, 256 per annullamento, 257 per errore o 258 per F2 in modalità diretta. |
| `ACTIONMENU INDEX ROW` | Legge la riga corrente. |
| `ACTIONMENU CLOSE ST` | Rilascia la vista. |

Controlla ST dopo ogni chiamata che lo restituisce. Vedi [DEV](../08_APPLICATIONS/DEV/DEV.cepr) e le [versioni richieste](../09_LIBRARIES/COMPATIBILITY.md).

## Navigazione

| Punto di partenza | Invio nell’elenco | I nell’elenco | Ritorno |
| --- | --- | --- | --- |
| EDITOR · Sfoglia | Apre il documento | Scheda in sola lettura | Dal documento si torna all’elenco |
| DEV · A o L senza build corrente | Carica il modulo CPM5 o CPM6 selezionato e torna alla Shell | Scheda in sola lettura | Esc conserva il sorgente e le opzioni |
| DEV · P → Tab | Scollega la libreria della riga scelta e conserva il file | — | Esc torna al menu P senza modifiche |
| DEV · Tab, C o S | Conferma l’ID e torna al menu | Scheda in sola lettura | Annullare la scelta preserva l’ID precedente |
| DEV · E o B senza selezione | Apre l’editor o avvia la compilazione | Scheda in sola lettura | Esc annulla l’operazione |
| FILES | Apre la scheda operativa | Apre la stessa scheda | Dalla scheda si torna all’elenco |

In **FILES**, **E** sulla scheda di un documento compatibile apre l’editor incorporato. All’uscita la scheda mostra l’ultimo ID salvato. Dopo F2 è la revisione, dopo F3 è la copia, anche se il nome è lo stesso. Se annulli F3 o scarti altre modifiche, rimane l’ultima risorsa confermata. L’elenco mantiene il filtro e l’ordine scelti. Una copia fuori filtro resta accessibile per ID.

**Esc** dalla scheda torna sempre all’elenco. In un documento con modifiche pendenti il primo Esc mostra l’avviso e un secondo Esc scarta le modifiche non salvate. Dopo **Nuovo testo** e **Apri per ID** si torna alla Shell perché si è entrati direttamente nel documento.

Le frecce verticali spostano la selezione nella pagina. PagSu e PagGiù cambiano pagina. **R** apre la ricerca, **O** cambia l’ordine, **T** alterna le versioni e **D** sceglie un ID della pagina visibile. Per togliere il filtro scegli la ricerca per nome e conferma il campo vuoto. Il filtro del tipo imposto dall’applicazione resta attivo.

Nel menu DEV una lettera o un numero evidenzia una voce e Invio la conferma. Sul pannello touch basta un tocco sul pulsante della voce. La scelta di una risorsa nell’elenco richiede ancora Invio. Nel menu principale **Tab** apre tutti i sorgenti. Alla riapertura di DEV nella stessa sessione **F4** ripristina gli ID e le opzioni previa verifica. Nei sottomenu **M** e **O**, **Esc** conserva l’opzione e torna a **P**.

## Campo Text di EDITOR nel browser

Durante la modifica di un documento, anche da DEV o FILES, puoi incollare più righe nel campo **Text**. **Insert** le inserisce conservando le righe vuote e l’eventuale accapo finale. EDITOR usa LF e converte le tabulazioni in quattro spazi. **Invio** aggiunge un altro accapo. Il limite per singolo inserimento è 64 KiB in UTF-8. Se lo superi, il testo resta nel campo e puoi suddividerlo. Per sorgenti grandi puoi anche usare l’importazione di DEV.

Finché il campo contiene testo, **Esc** avvisa e lo lascia intatto. Modificarlo annulla l’avviso. Un secondo **Esc** scarta il testo in attesa e passa la richiesta di uscita a EDITOR. Se il documento contiene anche modifiche già inserite e non salvate, resta attiva la normale conferma di EDITOR.

**F2** inserisce il testo in attesa e salva. Al primo salvataggio resta l’ordine descrizione, soggetti e nome. Dopo la conferma, l’intestazione mostra l’ID e il nome della risorsa corrente. `SAVED` conferma un nuovo ID. Premendo di nuovo F2 senza modifiche, compare `UNCHANGED` e l’ID resta invariato.

**F3** inserisce il testo e apre il salvataggio di una copia indipendente. Anche a parità di nome, dopo la conferma l’intestazione mostra l’ID della copia. Se la copia ha un nome escluso dal filtro, resta salvata ma non compare nel risultato corrente.
