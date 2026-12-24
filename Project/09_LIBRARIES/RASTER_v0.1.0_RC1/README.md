# RASTER 0.1.0 RC1 per CePr

Libreria per il profilo LINK RASTER 0.2, attraverso i servizi ENDPOINT
dell’OS 0.13.0 della Complete 1.9.0 STABLE. L’OS mantiene trasporto, framing e
sessione. Le operazioni aggiornano subito il raster; non esistono BEGIN,
END o PRESENT nel profilo RASTER.

## Prova immediata

1. Apri `START_EDITOR.html`, scegli **RASDEMO**, premi **Carica esempio** e
   **Compila**, poi **Scarica PASTE**. RASTER è già importata.
2. Carica il PASTE nel client della Complete 1.9.0 in LINKTERM.
3. Esegui `RASDEMO RUN` e scegli **View → RASTER**. Attesi sfondo nero,
   punto bianco, span rosso, diagonale gialla, verticale ciano e un piccolo
   tassello a scacchi rossi/blu, come RASTERLAB.
4. In **View → TERMINAL** controlla `RASDEMO OK` e il prompt. Ripeti il RUN,
   poi `ECHO OK`: la sessione deve restare LINKTERM. Il demo esegue un CLEAR
   esplicito a ogni avvio.

`READY/RASDEMO_PASTE.txt` è già compilato. **Apri lavoro** può importare
`READY/RASDEMO.cepr-workspace.json` con progetto, sorgente e libreria.
Il demo usa coordinate fisse per confrontarsi con il LAB: richiede almeno
321×241 pixel e RGB332, verificati prima di modificare l’immagine.

## Uso nel proprio programma

Importa `RASTER.cpl.json` e aggiungi `USE RASTER 0` al progetto. Il linker
eredita ABI 0.8 / feature ENDPOINT anche se il modulo chiama solo RASTER.
Le operazioni restituiscono un U16 nella prima destinazione, indicata con ST.
Controlla ST dopo ogni operazione.

| Chiamata CePr | Significato |
|---|---|
| `RASTER QUERY ST` | Legge e valida dimensioni e formati; azzera prima la cache. |
| `RASTER WIDTH W` | Larghezza logica in pixel; zero senza QUERY riuscita. |
| `RASTER HEIGHT H` | Altezza logica in pixel; zero senza QUERY riuscita. |
| `RASTER FORMATS F` | Maschera: bit 0 RGB332, bit 1 RGB565_LE, bit 2 RGB888. |
| `RASTER CLEAR ST RGB` | Cancella l’intera superficie al colore RGB. |
| `RASTER PLOT ST X Y RGB` | Scrive un pixel. |
| `RASTER SPAN ST X Y N RGB` | Scrive N pixel orizzontali, N maggiore di zero. |
| `RASTER PIXELS ST POINTS N RGB BYTES` | Scrive 1…62 punti dello stesso colore; valida tutti i punti prima dell’invio. |
| `RASTER BLIT ST RECT FORMAT PIXELS BYTES` | Scrive un blocco rettangolare in un singolo frame. |

RGB è un U32 `0xRRGGBB`, con byte alto zero. X, Y, N e BYTES sono U16.
Le coordinate sono indici di pixel, con origine in alto a sinistra: X deve
essere minore di WIDTH e Y minore di HEIGHT. Non sono coordinate normalizzate.
Non avvengono clipping, scaling o suddivisione automatica in più frame.

QUERY è obbligatoria all’avvio dell’applicazione e di ogni nuova sessione LINK.
Non ci sono dimensioni predefinite. Il ricevitore deve mantenere dimensioni
e formati costanti per la sessione; una nuova connessione richiede una nuova
QUERY. La cache della libreria appartiene al modulo e non rileva da sola
chiusure o riconnessioni avvenute mentre il programma non è in esecuzione.
Una QUERY fallita azzera tutti i getter e impedisce le operazioni di disegno.

## Buffer di punti e immagini

POINTS è l’indirizzo di un array U16 con coppie consecutive X,Y. BYTES è la
capacità leggibile dichiarata in byte, almeno `N*4`. La libreria legge solo
N coppie. Sono ammesse coordinate duplicate. Esempio di due punti:

```text
ARRAY POINTS U16 4 0
; dentro una funzione, dopo QUERY riuscita:
STORE POINTS 0 10
STORE POINTS 1 20
STORE POINTS 2 11
STORE POINTS 3 21
RASTER PIXELS ST POINTS 2 0xFFFF00 8
```

RECT è l’indirizzo di quattro U16 nell’ordine **X, Y, larghezza, altezza**.
PIXELS è l’indirizzo dei byte dell’immagine, in ordine per righe, senza padding.
BYTES deve coincidere esattamente con larghezza × altezza × byte per pixel.

| FORMAT | Codifica | Byte per pixel | Massimo pixel per BLIT |
|---:|---|---:|---:|
| 1 | RGB332, `RRRGGGBB` | 1 | 246 |
| 2 | RGB565, parola little-endian | 2 | 123 |
| 3 | RGB888, byte R,G,B | 3 | 82 |

```text
ARRAY RECT U16 4 0
ARRAY TILE BYTE 2 0
; dentro una funzione, dopo QUERY riuscita e verifica del formato RGB332:
STORE RECT 0 10
STORE RECT 1 20
STORE RECT 2 2
STORE RECT 3 1
STORE TILE 0 224
STORE TILE 1 3
RASTER BLIT ST RECT 1 TILE 2
```

Questo BLIT scrive un pixel rosso e uno blu. Il rettangolo completo deve
rientrare nella superficie. Il formato deve comparire in FORMATS; la maschera
non limita i colori di CLEAR, PLOT, SPAN e PIXELS.

Il chiamante deve fornire indirizzi validi e buffer realmente leggibili delle
dimensioni dichiarate: l’ABI non fornisce metadati automatici sulla memoria.
La libreria rifiuta i puntatori nulli e controlla dimensioni, conteggi e limiti
prima dell’invio. Un blocco più grande va suddiviso dal programma in BLIT
indipendenti; una lista più lunga va suddivisa in gruppi di massimo 62 punti.

## Stati, eventi e sessione

| Stato | Significato |
|---:|---|
| 0 | Successo del gateway OS. |
| 1…5 | Stato OS propagato: argomento, buffer insufficiente, input console, LINK non attivo, evento in attesa. |
| 256 | Colore superiore a `0xFFFFFF`. |
| 257 | Capabilities non valide: lunghezza, dimensioni nulle o maschera diversa da 1…7. |
| 258 | Nessuna QUERY riuscita nella cache corrente. |
| 259 | Coordinate fuori limite, span nullo o rettangolo nullo/fuori limite. |
| 260 | Conteggio punti, capacità, quantità di dati o dimensione del BLIT non valida. |
| 261 | Formato BLIT non definito o non supportato. |
| 262 | Puntatore nullo a un buffer richiesto. |

Una risposta capabilities più lunga del buffer di sei byte produce lo stato
OS 2. Tutti gli errori di validazione locale del disegno impediscono la
trasmissione del comando, anche se è invalido soltanto l’ultimo punto.
I controlli delle somme e dei prodotti evitano il wrap U16.

Lo stato zero di un invio non è un ACK del ricevitore. Gli eventuali errori
semantici remoti arrivano tramite SYSTEM/ERROR e spettano al dispatcher EVENT
del chiamante. QUERY usa una ricezione sincrona filtrata, adatta alla fase
di inizializzazione; nelle applicazioni con più eventi va coordinata con il
dispatcher. Senza risposta può attendere fino a un intervento gestito dall’OS.
Questa libreria non introduce timeout o un proprio dispatcher.

Le chiamate devono essere serializzate; i buffer sono privati al modulo.
Il programma termina con RETURN e torna al prompt LINKTERM. La libreria non
emette OPEN, CLOSE, SUSPEND o RESUME. Un CLOSE esplicito durante QUERY è
gestito dall’OS. L’OS rifiuta l’avvio del modulo da RAW prima del codice utente.

## Sorgenti e verifiche

I sorgenti canonici sono `RASTER.cepr` e `RASTER.project`; CPL, ASM e progetto
SDK sono generati. I sorgenti del demo sono in `06_EXAMPLES/RASTER`.
`node 02_TOOLCHAIN/generate_catalog.js`, dalla radice della suite, rigenera
librerie, catalogo e file READY. Non serve modificare OS, client o compilatore.

Sono passate 21 verifiche funzionali sul codice macchina nell’ISA simulata,
con contesti UART/TCP, e 16 tracce nel RasterReceiver corrente, controllando
anche i pixel risultanti. Sono inclusi test di limiti, formati, cache, payload
massimi, errori senza output, ripetizione e conservazione della sessione.
L’utente ha confermato «funziona» dopo la prova proposta di RASDEMO.
Il riscontro è registrato in
`08_RELEASE_VALIDATION/USER_ACCEPTANCE_2026-10-23.md` e consolida la
Development 1.9.0 STABLE. Trasporto e singoli passi non sono specificati.
La libreria conserva l’identità 0.1.0 RC1 e gli stessi sorgenti e artefatti
provati; il riscontro del demo non equivale al collaudo fisico di tutti
i casi limite della libreria.
