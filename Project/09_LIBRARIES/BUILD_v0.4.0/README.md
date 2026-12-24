# BUILD 0.4.0 STABLE VIRTUAL VERIFIED

Libreria per CePr 0.17.7, accettata con DEV 0.8.0 il 24 dicembre 2026 su CePrUgna Virtual. La dicitura RC1 identifica il sorgente collaudato. Il pacchetto contiene i sorgenti, il progetto, l’assembly, il progetto SDK e il CPL. Il servizio di compilazione è nel client unico distribuito con DEV 0.8.0 e Unified 3.5.0 STABLE.

Aggiungi `USE BUILD 0.4.0` al progetto e includi BUILD.cpl.json fra i pacchetti del compilatore. In DEV 0.8.0 è già disponibile nel catalogo. Non caricare il CPL come eseguibile nella Shell.

## Esempio di chiamata da una funzione CePr

```text
VAR ST U16 0
VAR RESULT_ID U32 0
VAR KIND U16 0
BUILD RESET
BUILD PROJECT PROJECT_ID
BUILD ATTACH ST LIBRARY_ID
IF EQ ST 0
    BUILD COMPILE ST SOURCE_ID
    IF EQ ST 0
        BUILD LAST_ID RESULT_ID
        BUILD LAST_KIND KIND
    ELSE
        BUILD PRINT_DIAG
    END
END
```

SOURCE_ID, PROJECT_ID e LIBRARY_ID sono ID U32 già acquisiti dal chiamante. Per un sorgente autonomo senza pacchetti esterni bastano RESET e COMPILE. La libreria attende direttamente gli eventi durante COMPILE e QUEUE_LOAD. Non eseguire contemporaneamente un altro ciclo EVENT AWAIT.

| Operazione | Contratto |
|---|---|
| RESET | Riporta le opzioni a CePr, Auto, catalogo attivo, progetto assente, nessuna libreria esterna |
| PROJECT ID | Associa un ID U32. Zero lo scollega |
| MODE N | 0 CePr, 1 SDK, 2 ASM, 3 OS, 4 ROM, 5 Suite |
| OUTPUT N | 0 Auto, 1 ASM, 2 SDK, 3 Paste, 4 Symbols |
| CATALOG N | 0 spento, 1 acceso |
| ATTACH ST ID | Aggiunge un ID CPL. ST vale 0 per successo, 1 per ID nullo, 2 per duplicato, 3 per elenco pieno |
| POP, COUNT N, LAST_LIB ID | Rimuove l’ultimo riferimento oppure legge il numero e l’ultimo ID |
| COMPILE ST ID | Richiede il build sull’ID sorgente. ST uguale a 0 indica successo |
| LAST_ID ID, LAST_SIZE N | ID e dimensione U32 dell’ultimo prodotto |
| LAST_KIND K | 5 CPM5, 6 CPM6, 7 libreria, 8 immagine, 9 assembly, 10 progetto SDK, 11 PASTE, 12 simboli |
| PRINT_DIAG | Stampa il messaggio ricevuto, fino a 160 byte UTF-8 |
| QUEUE_LOAD ST ID | Accoda un modulo CPM5 o CPM6. Restituisci il controllo alla Shell prima del trasferimento DATA |

Il servizio usa l’endpoint LINK 11. La richiesta 4 codifica in little endian ID richiesta U16, ID sorgente U32, ID progetto U32, modalità U8, catalogo U8, prodotto U8 e un byte riservato a zero. Seguono fino a 60 ID CPL U32. La risposta 128 contiene ID richiesta U16, opcode 4, stato, ID risultato U32, dimensione U32, tipo U8, lunghezza U8 e diagnostica. Per LOAD si usano 2 e 129. Il client mantiene la richiesta 3 per le applicazioni precedenti.

La verifica riguarda i percorsi provati in ambiente virtuale. Nessuna nuova qualifica hardware.
