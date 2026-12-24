# TERMINAL 0.1.0 RC1

Libreria CePr per il profilo LINK TERMINAL 0.3 accettato, endpoint 3.
Usa ENDPOINT dell'OS (ABI 0.8); non apre/chiude LINK e non costruisce framing.
Sorgenti, progetto, CPL, ASM e progetto SDK sono inclusi. Compilare con
Language 0.17.2 TEXT RC1 / SDK 0.5.0: la 0.17.2 corregge la copia di STR parametro.

## Prova pronta

Nell'editor scegli TERMDEMO; la dipendenza è già inclusa. Oppure carica
`READY/TERMDEMO_PASTE.txt` nel client e digita `TERMDEMO RUN` da LINKTERM,
vista TERMINAL. Il modulo misura 8450 byte. Mostra la scena di TERMLAB,
poi TERMDEMO OK e il prompt nella stessa sessione. Ripeti RUN, poi ECHO OK.
Il demo cancella lo schermo; richiede almeno 32 colonne, 17 righe,
CEPR_BASIC_16 e charset USER. Controlla queste capacità prima di disegnare.
Alla fine usa colori predefiniti, charset annunciato all'avvio, cursore visibile
alla riga 15; non ricostruisce schermo, colori o posizione precedenti.

## Importazione e ciclo di vita

Aggiungi `USE TERMINAL 0` al progetto e importa `TERMINAL.cpl.json`.
All'inizio di ogni RUN/nuova sessione chiama `TERMINAL FORGET`, poi
`TERMINAL QUERY ST`. Prosegui soltanto con ST=0. Nessun valore 80×60 è imposto.

QUERY valida l'intero record prima di sostituire la cache. Una risposta
malformata conserva l'ultima cache valida, come prescrive il profilo.
FORGET azzera la cache, senza inviare frame né cancellare lo schermo.
Non rileva automaticamente disconnessioni avvenute quando il modulo non gira:
non riutilizzare una cache attraverso una nuova sessione. I getter restituiscono
zero senza cache valida; le altre operazioni restituiscono 258.

QUERY è sincrona e bloccante, senza timeout proprio. Coordinarla con EVENT:
ENDPOINT RECEIVE filtra i frame; un evento trattenuto da AWAIT deve essere
consumato prima di cambiare lettore. Il codice è seriale, non rientrante;
TX/RX/cache sono privati al modulo collegato. L'OS resta proprietario della
sessione e gestisce CLOSE. RETURN normale riprende il prompt in LINKTERM.

## API pubblica

Ogni riga usa il prefisso TERMINAL. ST e tutti i risultati numerici sono U16;
FORGET è VOID. I valori immediati U16 massimi/default si scrivono `0xFFFF`.

| Chiamata | Contratto |
|---|---|
| `FORGET` | Invalida tutti i valori memorizzati. |
| `QUERY ST` | GET_CAPABILITIES e validazione della risposta completa. |
| `COLUMNS C`, `ROWS R` | Dimensioni in celle. |
| `COLORMODEL M`, `COLORCOUNT N`, `PALETTE P` | Modello 0…3, numero colori e identificatore palette. |
| `ACTIVE A`, `CHARSETS N` | Charset attivo noto e numero descrittori. |
| `DESCRIBE ST INDEX OUT BYTES` | Indice da zero; OUT U32 verso almeno 10 byte scrivibili. Scrive cinque U16: id, larghezza, altezza, numero codici, formato glifo. |
| `CLEAR ST`, `CLEARLINE ST` | Cancella schermo/riga conservando cursore, colori e charset. |
| `CURSOR ST ROW COLUMN` | Riga prima di colonna, da zero. Il ricevitore limita le coordinate allo schermo. |
| `UP ST N`, `DOWN ST N`, `LEFT ST N`, `RIGHT ST N` | N U16; zero ammesso. Clamp del ricevitore, senza wrap/scroll. |
| `VISIBLE ST VALUE` | 0 nasconde, 1 mostra. |
| `COLORS ST FG BG` | Indici minori di COLORCOUNT, oppure 0xFFFF per i default. Non disponibile nel modello NONE. |
| `CHARSET ST ID` | Seleziona un charset annunciato. ACTIVE è aggiornato dopo il successo del gateway. |
| `TEXT ST MESSAGE` | MESSAGE è uno STR valido, terminato da NUL; massimo 255 byte di testo UTF-8. La copia è limitata a 256 byte incluso NUL. |
| `UTF8 ST SOURCE BYTES` | SOURCE U32 verso BYTES byte leggibili; 0…255 byte di UTF-8 completo. SOURCE=0 ammesso soltanto per BYTES=0. |
| `NATIVE ST SOURCE BYTES` | Buffer come UTF8; ogni codice deve essere minore del code_count del charset attivo. |
| `GLYPHS ST ID START COUNT SOURCE BYTES` | Charset annunciato MONO_ROW8; 1…255 glifi, intervallo entro code_count; BYTES esatto = COUNT × altezza, massimo 251. SOURCE U32 non nullo e leggibile. |

Tutti i buffer devono essere validi per l'accesso dichiarato; un indirizzo
non nullo non prova la disponibilità della memoria. DESCRIBE non controlla
l'allocazione dell'array. TEXT richiede uno STR inizializzato; un valore nullo
non è una stringa vuota. I puntatori non sono memoria protetta dall'OS.

UTF-8: ciascun frame è autonomo; niente sequenze spezzate, overlong,
surrogati o scalari oltre U+10FFFF. C0, DEL e C1 sono vietati, salvo LF.
Il conteggio è in byte. TEXT rifiuta il troncamento prima di inviare dati.
Non sono interpretate sequenze ESC; nessuna suddivisione automatica in frame.
NATIVE conserva tutti gli 8 bit: con 256 codici, 0/127/128/255 sono glifi,
non controlli. Per MONO_ROW8 i pixel occupano i bit alti; i bit bassi inutilizzati
devono essere zero. A 8×8 si possono inviare al massimo 31 glifi per frame.

Capabilities: prefisso di 12 byte, fino a 34 descrittori di 7 byte.
Dimensioni non nulle; palette NONE, CEPR_BASIC_16, C64_VICII_16 o implementation-defined
secondo il modello/numero colori; descrittori unici con ID non nullo,
1…256 codici, dimensioni non nulle e formato 0/1. USER è 8×8/256/MONO_ROW8;
MONO_ROW8 ha larghezza 1…8. Il charset attivo deve essere annunciato (oppure
zero se nessuno). Gli ID non noti sono trattati secondo il descrittore annunciato.

## Stati

ST=0 significa successo del gateway OS, **non** conferma che il ricevitore
abbia applicato il comando. Un successivo errore del ricevitore segue il
percorso diagnostico SYSTEM/ERROR dell'OS/client. ACTIVE dopo CHARSET esprime
l'ultima selezione inviata con successo; QUERY aggiorna il valore remoto.
Gli errori locali sotto elencati impediscono l'invio dell'operazione errata.
QUERY invia necessariamente la richiesta prima di validarne la risposta.

| Stato | Significato |
|---:|---|
| 0 | Successo gateway / operazione locale. |
| 1…5 | Stato OS propagato senza rimappatura; vedere ABI ENDPOINT (4 sessione assente, 5 evento trattenuto). |
| 256 | Indice colore non valido. |
| 257 | Capabilities malformate o incoerenti; cache precedente conservata. |
| 258 | QUERY valida richiesta. |
| 259 | Visibilità diversa da 0/1. |
| 260 | Lunghezza, capienza, conteggio/intervallo non valido o TEXT troncato. |
| 261 | Colore/charset/formato non supportato o indice descrittore inesistente. |
| 262 | Puntatore nullo quando servono dati. |
| 263 | UTF-8 non valido o controllo vietato. |
| 264 | Codice nativo fuori intervallo. |
| 265 | Bit riservati del glifo non nulli. |

## Prove e limiti

3 moduli di prova compilati senza warning; 30 gruppi ISA con vero codice OS
e moduli, UART/TCP simulati. Verificati errori, cache, limiti, chiusura esplicita,
ritorno in LINKTERM, ECHO e regressione TEXT. 14 tracce attraversano il
TerminalModel invariato del client, controllando celle, colori, cursore e glifi.
Le capacità alternative sono testate con risposte simulate; il client corrente
resta 80×60, CEPR_BASIC_16, USER. Nessuna prova hardware/browser reale nuova.
Comandi ripetibili in `08_RELEASE_VALIDATION/README_FIRST.txt` dalla radice suite.

## Riscontro utente del 25 ottobre 2026

L'utente ha confermato «funzionano» dopo la consegna delle due suite e la prova
proposta di TERMDEMO. Il verbale è in
`08_RELEASE_VALIDATION/USER_ACCEPTANCE_2026-10-25.md` dalla radice della suite.
Trasporto e singoli casi non sono specificati. La Development 1.10.0 è promossa
a STABLE; questa libreria conserva nome, sorgenti, CPL e file READY 0.1.0 RC1.
Il riscontro del percorso proposto non viene esteso a tutti i casi limite.
