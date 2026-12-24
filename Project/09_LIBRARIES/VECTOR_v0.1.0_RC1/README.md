# VECTOR 0.1.0 RC1 per CePr

Libreria CePr per il profilo LINK VECTOR 0.2, tramite i servizi ENDPOINT
dell’OS 0.13.0 della Complete Suite 1.9.0 STABLE. La libreria prepara i payload;
l’OS mantiene la sessione LINK, il framing e il trasporto UART/TCP.

Nell’editor scegli **VECDEMO** e premi Compila: VECTOR è già importata.
Per un tuo progetto importa `VECTOR.cpl.json` e aggiungi `USE VECTOR 0`
al file `.project`. Il linker dichiara automaticamente ABI 0.8 e feature ENDPOINT
nel modulo, anche quando il suo sorgente usa soltanto le funzioni VECTOR.

## Prova immediata

1. Dal client della Complete 1.9.0 carica `READY/VECDEMO_PASTE.txt` in LINKTERM.
2. Esegui `VECDEMO RUN`.
3. Scegli View → VECTOR: attesi cornice ciano, quadrato magenta e diagonali gialle.
4. In View → TERMINAL sono attesi `VECDEMO OK` e il prompt. Ripeti il comando:
   la sessione rimane la stessa. Il demo esegue un CLEAR esplicito a ogni avvio.

Il PASTE è pronto anche senza compilare. `READY/VECDEMO.cepr-workspace.json`
si apre con **Apri lavoro** e contiene sorgente, progetto e libreria.

## API pubblica

Tutte le operazioni restituiscono un U16 nella prima destinazione.

| Chiamata CePr | Significato |
|---|---|
| `VECTOR QUERY ST` | Richiede e legge CAPABILITIES; azzera la cache prima del tentativo. |
| `VECTOR MAXITEMS N` | Numero massimo di elementi per scena dopo QUERY riuscita. |
| `VECTOR ASPECTX X` / `VECTOR ASPECTY Y` | Rapporto d’aspetto dichiarato dal ricevitore. |
| `VECTOR FLAGS FLAGS` | Flag: bit 0 colore, bit 1 clear. |
| `VECTOR CLEAR ST 0x000000` | Cancella la scena e imposta lo sfondo RGB; solo fuori da BEGIN/END. |
| `VECTOR BEGIN ST` | Inizia una nuova scena. |
| `VECTOR COLOR ST 0x00FFFF` | Imposta il colore RGB degli elementi successivi. |
| `VECTOR MOVE ST X Y` | Sposta il punto corrente senza disegnare. |
| `VECTOR LINE ST X Y` | Disegna dal punto corrente al nuovo punto. Richiede un MOVE precedente. |
| `VECTOR END ST` | Conclude e presenta la scena. |

I colori sono U32 nella forma `0xRRGGBB`, con byte alto zero. Le coordinate sono
U16 normalizzate da 0 a 65535 su ciascun asse: non sono pixel. I getter delle
capabilities restituiscono zero finché QUERY non riesce e dopo ogni QUERY fallita.
SET_COLOR, MOVE_TO e LINE_TO contano come elementi rispetto a MAXITEMS.

## Stati e uso con eventi

Gli stati delle operazioni di I/O sono quelli dell’OS: 0 successo, 1 argomento
non valido, 2 buffer insufficiente, 3 input console in attesa, 4 LINK non attivo,
5 evento in attesa. QUERY aggiunge 257 per capabilities non valide. CLEAR e
COLOR aggiungono 256 per un colore superiore a `0xFFFFFF`; in quel caso non
trasmettono alcun frame. Consultare l’ABI inclusa nella guida per il dettaglio.

Lo stato 0 di un invio conferma il successo del gateway OS: il protocollo non
prevede un ACK per ogni comando grafico. Gli errori semantici del ricevitore
sono eventi SYSTEM/ERROR, leggibili tramite EVENT dal programma chiamante.
Rispettare BEGIN/END e le capabilities; l’applicazione gestisce le risposte.

QUERY è una chiamata sincrona con ricezione filtrata, adatta all’inizializzazione
prima di avviare altri flussi di eventi. Può attendere finché non arriva una
risposta o finché l’OS non gestisce un’interruzione. In un’applicazione che
gestisce più sorgenti contemporaneamente, coordinare questa lettura con il
dispatcher EVENT dell’applicazione. Questa versione non introduce un dispatcher.
I buffer sono privati al modulo collegato e le chiamate devono essere serializzate.

Il demo termina con RETURN e torna al prompt LINKTERM. Non invia OPEN, CLOSE,
SUSPEND o RESUME. Un comando esplicito CLOSE durante QUERY è gestito dall’OS.
Il tentativo di eseguire il modulo da RAW viene rifiutato prima del codice utente.

## Sorgenti e verifica

`VECTOR.cepr` e `VECTOR.project` sono i sorgenti canonici; `.cpl.json`, `.asm`
e `.sdk-project` sono generati. I sorgenti del demo sono in `06_EXAMPLES/VECTOR`.
`node 02_TOOLCHAIN/generate_catalog.js` dalla radice della suite rigenera il
pacchetto, il catalogo dell’editor e tutti gli artefatti READY del demo.

Sono passati i test su ISA emulata con il vero OS e la riproduzione delle
tracce nel VectorReceiver corrente. I payload del demo coincidono con quelli
del VECTORLAB accettato. Il 22 ottobre 2026 l’utente ha risposto «funziona» alla prova VECDEMO,
consolidando la Development 1.8.0. L’identità del componente 0.1.0 RC1 è
conservata; il riscontro non specifica il trasporto o tutti i singoli test.
