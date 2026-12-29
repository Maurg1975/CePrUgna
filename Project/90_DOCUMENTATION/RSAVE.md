# API per i programmi CePr

## EDITOR 0.10.0

L’intestazione mostra `New document` fino alla prima pubblicazione. Poi indica l’ID corrente e il nome della risorsa. Con F2 o Ctrl+S, `SAVED` conferma una pubblicazione e `UNCHANGED` indica che la risorsa era già salvata. F3 crea una risorsa indipendente anche se il testo è invariato. L’annullamento mantiene l’ID corrente.

Il modulo espone i tre comandi Shell NEW, BROWSE e OPEN con ID opzionale. Le quattro operazioni pubbliche restano compatibili con la versione 0.9.0. Esempio di chiamata da un modulo CePr con `USE EDITOR 0.10.0` e le librerie CPL elencate in REBUILD_CRM.py per DEV.

```text
VAR ESITO U16 0
VAR ID U32 0
DEFINE NUOVO
    EDITOR NEW_TYPED ESITO "text/x-cepr"
    EDITOR LAST_ID ID
    RETURN
END
```

Per una nuova risorsa il chiamante indica il tipo. La Shell passa `text/plain` e DEV passa `text/x-cepr`. Il sottotipo in questa versione comincia con una lettera minuscola ASCII o una cifra e può contenere anche punto, trattino, segno più e trattino basso. Il tipo completo deve iniziare con `text/` e occupare al massimo 128 byte, senza parametri. Il tipo deve essere semplice e la codifica UTF-8. Non si verifica la sintassi del linguaggio durante il salvataggio.

`EDITOR OPEN_RESOURCE ESITO ID` apre per ID e legge i metadati della risorsa. Sono ammessi anche altri tipi testuali conformi al criterio sopra, per esempio `text/markdown`, tramite ID o chiamata applicativa. La ricerca di EDITOR mantiene il filtro per testo semplice e CePr. EDITOR accetta fino a 4 MiB in apertura, nei limiti del pool assegnato da TEXTINPUT. Sono invariati i vincoli sui caratteri dell'editor e del terminale.

`LAST_STATUS` restituisce 1 per documento salvato, 2 per uscita senza modifiche, 3 se si scartano modifiche e 4 in caso di errore. Con NEW_TYPED, LAST_ID resta zero fino alla prima pubblicazione riuscita. Dopo una pubblicazione si conserva l'ultimo ID anche se si scartano modifiche successive. Con OPEN_RESOURCE verificare l'esito prima di usare LAST_ID. In EDITOR 0.10.0 la chiamata imposta l’ID di apertura prima di leggere il documento. Solo una pubblicazione riuscita lo sostituisce. Se un salvataggio successivo fallisce, FILES 0.10.0 segnala l’errore e conserva l’ultimo ID confermato. Un errore in apertura lascia selezionata la risorsa iniziale.

## Invio del testo a blocchi

Questa estensione di RSAVE consente di leggere direttamente da TEXTINPUT. Il chiamante ha l'uso esclusivo del canale FILE durante la sequenza. Non cambiare configurazione fino alla fine.

1. `RESOURCESAVE CONFIG ST TIPO "utf-8"` inizializza la sessione. Per un padre esistente indicare anche `RESOURCESAVE REVISION ST ID`. Per F3 fornire i suggerimenti da mostrare con NAME e SUGGEST.
2. `RESOURCESAVE BEGIN_SAVE ST TOTALE MODO` apre una scrittura. TOTALE è U32. MODO è U16, 0 per il salvataggio normale e 1 per un originale indipendente. La maschera si apre se manca il padre o se MODO vale 1. In presenza di un terminale attivo si usa il suo profilo. All'avvio di una nuova sessione il chiamante deve invalidare con TERMINAL FORGET un eventuale profilo obsoleto. Stato 512 significa annullamento.
3. Per ogni blocco usare `RESOURCESAVE APPEND ST BUF N` con indirizzo U32 e lunghezza U16 da 1 a 192 byte. Al primo errore interrompere la sequenza. Un errore di APPEND chiude la scrittura. Per un errore di lettura locale chiamare `RESOURCESAVE ABORT_SAVE ST` che restituisce lo stato di chiusura.
4. `RESOURCESAVE FINISH ID` pubblica solo se sono stati inviati esattamente i byte dichiarati. Per zero byte saltare APPEND. Un ID zero indica errore. Consultare STATUS e CLOSE_STATUS. In caso di perdita del collegamento durante la conferma, controllare il catalogo prima di riprovare.

# RESOURCESAVE 0.2.0 STABLE VIRTUAL VERIFIED

La libreria CePr gestisce un documento alla volta. Il chiamante possiede i byte del contenuto e decide quali dati tecnici e relazioni associare. La maschera gestisce descrizione, soggetti e nome. Il browser assegna l’ID e calcola le date secondo la politica CRM dell’orologio attendibile.

## Esempio minimo

Nel progetto dichiara `USE RESOURCESAVE 0.2.0`. Per la compilazione passa i pacchetti CPL di RESOURCESAVE, FILE 0.6.1, INPUT 0.1.0, TERMINAL 0.1.1, FORM 0.2.0 e LISTVIEW 0.1.0. Per utilizzare anche RS aggiungi RESOURCESELECT e SEARCH come in `08_APPLICATIONS/SAVEDEMO/SAVEDEMO.project`. Usa le versioni di questo archivio per evitare di mescolare dipendenze FILE differenti.

```text
ARRAY BUF BYTE 64 0
VAR ST U16 0
VAR N U16 0
VAR SIZE U32 0
VAR ID U32 0
DEFINE RUN
    TEXT TEXTCOPY BUF "Prova di salvataggio" ST
    TEXT LENGTH N BUF
    SET SIZE 0
    ADD SIZE N
    RESOURCESAVE CONFIG ST "text/plain" "utf-8"
    IF NE ST 0
        RETURN
    END
    RESOURCESAVE SAVE ID BUF SIZE
    RESOURCESAVE STATUS ST
    IF NE ID 0
        CONSOLE PRINT ID 10
        NL
    END
    RETURN
END
```

Per un modulo reale controlla lo stato di ogni chiamata di configurazione. Il sorgente completo della demo è in `08_APPLICATIONS/SAVEDEMO/SAVEDEMO.cepr`. Il nome pubblico è RESOURCESAVE. RSAVE è l’abbreviazione usata nella documentazione.

## Contratto delle chiamate

| Chiamata CePr | Comportamento |
| --- | --- |
| `CONFIG ST MIME CHARSET` | Inizia un documento. Azzera padre, suggerimenti, metadati e relazioni. Entrambi gli argomenti sono STR. Usa una codifica vuota per dati binari. |
| `SUGGEST ST DESC CSV` | Propone descrizione e soggetti modificabili. Esempio con due STR, `"Prova"` e `"audio, musica"`. |
| `NAME ST NOME` | Imposta un nome proposto. L’estensione rimane parte del nome. |
| `META ST CHIAVE VALORE` | Aggiunge un metadato tecnico testuale, fino a otto coppie. Per chiavi ripetute prevale l’ultima assegnazione. |
| `RELATE ST TIPO DEST` | Aggiunge una relazione uscente verso un ID U32 esistente. Massimo otto. `revision_of` e `built_from` sono riservati. |
| `REVISION ST ID` | Seleziona il padre U32 di una risorsa già aperta. Zero richiede un nuovo originale al prossimo SAVE. |
| `SAVE ID BUF SIZE` | Pubblica un originale tramite la maschera oppure una revisione diretta quando esiste un padre. L’ID restituito diventa il padre successivo. |
| `SAVE_AS ID BUF SIZE` | Mostra la maschera e pubblica un nuovo originale, senza legame automatico di revisione. |
| `STATUS ST` | Stato dell’ultimo salvataggio. |
| `CLOSE_STATUS ST` | Stato della chiusura dell’handle FILE, separato dall’esito di pubblicazione. |
| `GET_NAME ST BUF CAP` | Copia il nome presente nella maschera in un buffer di almeno 161 byte, NUL compreso. Per una revisione esterna il nome autorevole si legge tramite FILE NAME_GET. |

Le funzioni con ST restituiscono U16. SAVE e SAVE_AS restituiscono un ID U32 oppure zero. La coppia BUF/SIZE è un indirizzo U32 e una lunghezza U32, con dati contigui accessibili fino al ritorno. I byte, inclusi gli zeri, viaggiano in blocchi da 192. Il limite del protocollo applicato dalla libreria è 12.582.528 byte, subordinato alla memoria disponibile. Non è una misura della RAM disponibile. Non passare un puntatore non valido.

Esegui CONFIG una volta per documento. Dopo un errore nella configurazione ripeti CONFIG e reimposta i parametri. Una revisione eredita nome, descrizione e soggetti dal padre al momento del commit. Tipo, codifica, metadati tecnici e legami applicativi provengono dalla configurazione attiva. Le altre relazioni del padre non vengono duplicate automaticamente. SAVE_AS ripropone gli ultimi campi della sessione o i suggerimenti ricevuti. Quando apri un documento esterno, fornisci esplicitamente i valori iniziali con SUGGEST e NAME. Un annullamento ripristina i campi precedenti. Se SAVE_AS fallisce, il nome, la descrizione e i soggetti tornano ai valori della risorsa attiva. In caso di successo confermato, un problema di chiusura non annulla il nuovo ID.

## Validazione ed errori

- Il nome richiede da 1 a 160 byte UTF-8 e non può contenere solo spazi. Gli omonimi sono ammessi.
- La descrizione facoltativa usa `resource.description` e occupa al massimo 128 byte. Un campo vuoto viene omesso.
- La riga Subjects contiene al massimo 248 byte. La virgola separa i soggetti e non ha un meccanismo di escape. Il client scarta le voci vuote, normalizza in NFC, converte in minuscolo, compatta gli spazi e deduplica. Ogni voce deve rientrare in 128 byte anche dopo la normalizzazione.
- Tipo, codifica, valore tecnico e tipo di relazione hanno un massimo di 128 byte ciascuno. Le chiavi occupano al massimo 96 byte. Non usare il prefisso interno `_file.` o le chiavi già gestite da CONFIG e SUGGEST.
- Durante la finestra la libreria usa il terminale e riceve gli eventi in modo esclusivo. Richiede almeno 68×25. Il chiamante sospende il proprio ciclo di eventi, attende il completamento delle richieste FILE e SEARCH pendenti e ridisegna la propria schermata al ritorno. Non serve un pool TEXTINPUT.
- ST 0 indica successo, 512 annullamento, 256 FILE occupato, 257 parametri non validi, 260 problema LINK, 261 risposta malformata, 262 terminale indisponibile. Gli stati remoti FILE includono 1 richiesta non valida, 2 ID mancante, 3 duplicato di una relazione, 7 quota, 8 I/O, 9 operazione non supportata e 11 nome non valido.
- Una risposta di commit positiva con ID valido resta un successo anche se CLOSE fallisce. In caso di perdita del collegamento durante il commit, controlla il catalogo prima di riprovare. La transazione protegge l’integrità dei dati ma la risposta potrebbe non essere arrivata.

## Compatibilità

FILE 0.6.1 estende l’endpoint 10 di FILE v3 con due operazioni sperimentali. Gli interi sono little-endian. Dopo il request ID U16, 38 (SAVE_CATALOG) riceve handle esteso a U32 e lista UTF-8, vuota per le revisioni. 39 (SAVE_LINK) riceve handle esteso a U32, destinazione U32, lunghezza U8 e tipo UTF-8. La risposta di successo non ha dati ulteriori. Un client privo dell’estensione può rifiutare l’operazione prima del commit.

Solo gli handle che hanno attivato il catalogo usano la nuova logica. COMMIT pubblica contenuto, metadati, soggetti, relazioni, contatore ID e aggiornamento dell’indice in un’unica transazione IndexedDB. CLOSE prima del commit scarta i dati privati. Lo schema resta 4, il formato backup resta 3. Il client usa `CePrUgna_FILE_CRM_BACKUP_RC1` sulla stessa origine locale della 3.1.0.

Il progetto SAVEDEMO collega RESOURCESELECT 0.12.0. Per i nuovi moduli con il selettore completo usa RESOURCESELECT 0.14.0 e RESOURCEINFO 0.1.1. Vedi [dipendenze e passaggio di controllo](UI.md).
