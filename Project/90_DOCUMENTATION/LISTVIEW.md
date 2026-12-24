# FORM 0.2.0 STABLE e LISTVIEW 0.1.0 STABLE

FORM è il contenitore della schermata. Ogni controllo possiede un ID U16 univoco da 1 a 16. La lista è un solo controllo anche quando occupa più righe. Le risorse hanno ID U32 propri. Nella demo, se l'utente sceglie il secondo Appunti, FORM restituisce la sorgente 3 e LISTVIEW restituisce la risorsa 700001.

La versione 0.1.0 di LISTVIEW supporta una FORM attiva, fino a 16 controlli complessivi e una sola lista. Il chiamante importa FORM 0.2.0, LISTVIEW 0.1.0, INPUT 0.1.0 e TERMINAL 0.1.1. Le dichiarazioni di progetto e i pacchetti CPL sono in 09_LIBRARIES.

## Configurazione

Sequenza di esempio con due colonne e otto righe visibili. Il frammento mostra l'ordine delle chiamate. Prima di PAGE il chiamante prepara intestazioni, celle e ID. Dopo ogni chiamata con risultato ST, proseguire solo se ST vale zero. Per il flusso completo vedi [RESOURCESELECT](../09_LIBRARIES/RESOURCESELECT_v0.14.0/RESOURCESELECT.cepr).

```text
FORM BEGIN_UI ST COLS ROWS
LISTVIEW INIT ST 8
LISTVIEW COLUMN ST FIRSTC 12 10 1
LISTVIEW COLUMN ST NAMES 96 36 0
LISTVIEW PAGE ST IDS N F REMEMBER
FORM LIST ST 3 4 2
FORM START ST 3
FORM PAINT ST
```

| Chiamata | Contratto |
|---|---|
| `LISTVIEW INIT ST VISIBLE` | Da 1 a 32 righe di dati, più una riga di intestazione. |
| `LISTVIEW COLUMN ST BASE STRIDE W RIGHT` | Registra da 1 a 4 colonne in ordine. BASE è l'indirizzo U32 del buffer. STRIDE da 2 a 256 byte, W almeno 3 celle, RIGHT 0 a sinistra o 1 a destra. |
| `LISTVIEW PAGE ST IDS N F REMEMBER` | Attiva fino a 32 righe. Se REMEMBER è presente seleziona quell'ID, altrimenti seleziona la prima riga disponibile. F vale 0 per pagina unica, 1 per precedente disponibile, 2 per successiva, 3 per entrambe. |
| `FORM LIST ST ID ROW COL` | Registra la lista dopo la prima PAGE riuscita. Coordinate da zero. FORM verifica l'intero rettangolo contro gli altri controlli e i bordi. |
| `FORM START ST ID` | Avvia la schermata con il focus sul controllo indicato. L'ID 0 sceglie il primo disponibile. |

La larghezza è pari a due celle per il marcatore, più le larghezze delle colonne e due spazi tra ogni coppia adiacente. Il limite complessivo è 180 celle. FORM riserva l'ultima colonna del terminale. Le celle troppo lunghe vengono abbreviate con tre punti senza spezzare il codice UTF-8. Il conteggio considera una cella per valore scalare Unicode, senza calcolare la larghezza dei grafemi composti o doppi.

## Buffer e validazione

Per ogni colonna l'applicazione riserva almeno (N + 1) × STRIDE byte contigui. Il primo blocco contiene l'intestazione, il secondo contiene il testo della riga con indice 0 e così via. Anche con N uguale a zero serve l'intestazione. Ogni blocco contiene UTF-8 valido terminato da NUL entro STRIDE, senza caratteri di controllo C0, DEL, C1 o BOM. Il chiamante garantisce la validità degli indirizzi e la capienza dei buffer.

IDS contiene N valori U32 univoci e diversi da zero. PAGE copia gli ID e conserva i riferimenti alle colonne. I testi possono quindi coincidere. I buffer delle colonne devono restare disponibili fino a CLOSE. Dopo averli riscritti chiamare PAGE prima del prossimo disegno. Se la validazione fallisce la lista perde dati e selezione e al ridisegno si svuota. Ripresentare una pagina valida prima di riprendere la selezione.

## Eventi

L'applicazione mantiene un unico ciclo EVENT AWAIT. Dopo INPUT DECODE riuscito chiama FORM STEP ST una volta, poi FORM ACTION A e FORM SOURCE ID. I tasti di navigazione della lista agiscono solo quando ha il focus. Dopo aver gestito l'azione, eseguire FORM PAINT ST se la schermata rimane aperta.

| ACTION | Significato | Risposta del chiamante |
|---|---|---|
| 0 | Nessuna azione | Ridisegnare se necessario. |
| 1, 2 | Testo cambiato, focus cambiato | Aggiornare lo stato del campo o del controllo attivo. |
| 3, 4, 5 | Conferma della form, annullamento, pulsante | Applicare le regole della schermata. |
| 6, 7 | Campo pieno, testo non valido | Segnalare l'errore nel campo. |
| 8 | Selezione spostata da ↑, ↓, Home o Fine | Leggere SELECTED e aggiornare l'anteprima. |
| 9 | Scelta con Invio o F2 sulla lista | Leggere SELECTED. La lista vuota non produce questa azione. |
| 10, 11 | PagSu, PagGiù | Memorizzare l'ID corrente, caricare la pagina richiesta e passare a PAGE l'ID da ripristinare. |

Tab e Maiusc+Tab cambiano controllo. La lista non legge eventi in autonomia. Su una pagina le frecce si fermano ai limiti. Le richieste di cambio pagina dipendono da F. La demo conserva un ID per pagina. Le lettere dei menu sono interpretate dall'applicazione solo con il focus sulla lista.

| Chiamata | Risultato |
|---|---|
| `LISTVIEW SELECTED RID` | ID U32 selezionato, 0 se vuota. |
| `LISTVIEW SELECT_ID ST RID` | Seleziona un ID già caricato e lo rende visibile. Se assente restituisce 3 mantenendo la selezione. |
| `LISTVIEW INDEX I` | Indice U16 nella pagina da 0, oppure 65535 se vuota. |
| `LISTVIEW TOP I` | Indice U16 della prima riga visibile. |
| `LISTVIEW COUNT N` | Righe caricate nella pagina. |

WIDTH, HEIGHT, ATTACH, KEY, DIRTY, PAINT e RESET sono operazioni di collegamento usate da FORM. Per terminare, il proprietario che ha aperto la schermata chiama FORM CLOSE ST anche dopo errori di configurazione. Il rilascio ripristina colori e cursore, azzera lo stato della lista e lascia al chiamante la proprietà dei buffer.

I codici ST sono locali. 0 indica successo, 1 stato errato, 2 occupato, 3 argomento o ID non valido, 4 capacità superata, 5 geometria non valida, 6 errore di buffer o UTF-8, 7 focus non disponibile, 8 errore di comunicazione. In caso di errore di comunicazione interrompere il ciclo e tentare la chiusura conservando il primo errore.
