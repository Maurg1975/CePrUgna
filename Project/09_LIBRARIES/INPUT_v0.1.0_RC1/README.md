# INPUT 0.1.0 RC1

Libreria CePr per INPUT (endpoint 1) e TEXT (endpoint 2). Importa `INPUT.cpl.json`
e aggiungi `USE INPUT 0` al progetto. Richiede EVENT ABI 0.9 e LINKTERM.
Il chiamante riceve i frame: **INPUT non esegue alcuna ricezione**. Il risultato
zero di INTEREST indica successo del gateway OS, non un ACK del browser.

## Ricezione e durata dello stato

A ogni RUN o nuova sessione esegui `INPUT RESET`. Abilita il puntatore/gamepad
con `INPUT INTEREST ST MASK`, controlla ST e ricevi con un solo `EVENT AWAIT`.
Passa endpoint, opcode, buffer e lunghezza a `INPUT DECODE ST EP OP BUFFER LENGTH`.
Instrada gli altri eventi verso i gestori dell'applicazione. Non affiancare a
questo ciclo lettori filtrati ENDPOINT RECEIVE/QUERY che possono scartare eventi.

DECODE preserva il buffer ricevuto. Valida l'intero payload prima di modificare
lo stato persistente. Ogni tentativo, anche fallito o non gestito, azzera i campi
dell'ultimo evento: KIND, KEY, KEYCHANGE, DX, DY, TEXTLEN. I tasti premuti, la
posizione, i pulsanti e il controller rimangono invariati su errori/non gestiti.
TEXTCOPY è disponibile fino al successivo DECODE o RESET, anche se il chiamante
ha riutilizzato il proprio buffer. Non aggiunge NUL e non interpreta terminatori.

Alla fine esegui INTEREST 0. L'OS disabilita anche automaticamente l'interesse al
ritorno del modulo. RESET è solo locale e non modifica la sottoscrizione.
RETURN lascia aperta LINKTERM. SYSTEM/CLOSE è gestito dall'OS e termina la sessione;
SYSTEM/ERROR può arrivare ad AWAIT e va gestito dall'applicazione.
La libreria è a stato singolo per istanza collegata, non rientrante.

## API pubblica (24 funzioni)

In tabella i getter e le chiamate sono tutti nel namespace `INPUT`.
ST, destinazioni e parametri sono U16 salvo MASK (risultato U32), BUFFER/OUT (U32).
Gli ARRAY possono essere passati come indirizzi ai parametri U32.

| Chiamata | Contratto |
|---|---|
| `RESET` | Azzera stato osservabile e ultimo evento; nessun frame. |
| `INTEREST ST MASK` | 0 nessuno, 1 pointer, 2 gamepad, 3 entrambi. Keyboard/TEXT sempre disponibili. |
| `DECODE ST EP OP BUFFER LENGTH` | Un payload ricevuto, massimo 255 byte; successo 0. |
| `KIND K` | Tipo dell'ultimo evento accettato; zero su errore/non gestito/reset. |
| `KEY K` | Codice U16 per DOWN/UP; zero per altri eventi (zero è anche un codice valido). |
| `KEYCHANGE C` | 1 solo se DOWN/UP/ALLUP cambia effettivamente l'insieme dei tasti premuti. |
| `HELD N` | Numero dei tasti premuti. |
| `DOWN D CODE` | 1 se CODE è premuto, altrimenti 0. |
| `POSITIONED P` | 1 dopo la prima posizione assoluta; 0 dopo RESET. |
| `X X`, `Y Y` | Ultima posizione assoluta U16 0…65535; inizialmente 0. |
| `DX D`, `DY D` | Delta S16 dell'ultimo REL/WHEEL come bit U16; zero per gli altri eventi. |
| `BUTTONS B` | Snapshot U16 dei pulsanti pointer, indipendente dalla posizione. |
| `LAYOUT L` | Layout gamepad 0 generico, 1 standard. |
| `AXES N`, `BUTTONCOUNT N` | Numero di assi/pulsanti del controller. |
| `MASK M` | Snapshot digitale U32 del gamepad. |
| `AXIS V INDEX` | Asse S16 come bit U16; indice da zero, non disponibile restituisce 0. |
| `AXISNORM V INDEX` | Asse convertito in U16 0…65535; centro e indice non disponibile: 32768. |
| `VALUE V INDEX` | Valore analogico U16 del pulsante; indice non disponibile: 0. |
| `PRESSED V INDEX` | Bit digitale della maschera, 0/1; indice non disponibile: 0. |
| `TEXTLEN N` | Byte del TEXT appena accettato, altrimenti 0. |
| `TEXTCOPY ST OUT CAPACITY` | Copia esatta in memoria del chiamante; niente scrittura su errore. |

## Eventi, validazione e stato

| KIND | Endpoint/opcode | Dati |
|---:|---|---|
| 1 / 2 | INPUT 1 / 2 | KEY_DOWN / KEY_UP, esattamente 2 byte U16 LE. |
| 3 | INPUT 3 | ALL_KEYS_UP, vuoto. |
| 4 | INPUT 4 | POINTER_ABS: X,Y U16 LE, 4 byte. |
| 5 | INPUT 5 | POINTER_REL: DX,DY S16 LE, 4 byte. |
| 6 | INPUT 6 | POINTER_BUTTONS: maschera U16 LE, 2 byte. |
| 7 | INPUT 7 | POINTER_WHEEL: DX,DY S16 LE, 4 byte. |
| 8 | INPUT 8 | CONTROLLER_STATE, prefisso 8 byte e array secondo il profilo. |
| 9 | INPUT 9 | CONTROLLER_NEUTRAL, vuoto. |
| 10 | TEXT 1 | Frammento UTF-8 completo, 0…255 byte. |

Keyboard usa l'intero spazio U16, compresi 0 e 65535, e gestisce **64 tasti
simultanei**. DOWN ripetuto e UP già rilasciato sono idempotenti. Il 65° tasto
distinto ritorna 261 senza alterare lo stato; una successiva release libera
una posizione. ALLUP azzera l'insieme atomicamente. I modificatori sono codici
tasto ordinari; non esiste una maschera di modificatori separata nel profilo.
Il limite è della libreria, non una restrizione dei codici del protocollo.

REL e WHEEL non modificano X/Y assoluti; il chiamante decide accumulo, clamp e
scala. Per interpretare un delta U16 come intero con segno, valori >=32768
rappresentano `valore - 65536`. AXISNORM usa `bit XOR 0x8000`: -32768→0,
0→32768, 32767→65535. Nessuna deadzone o ripetizione tasti implicita.

CONTROLLER_STATE valida layout 0/1, massimo 8 assi e 32 pulsanti, flag zero,
lunghezza esatta `8 + 2*assi + 2*pulsanti` e bit della maschera fuori dai pulsanti
annunciati a zero. Layout standard richiede 4 assi e 17 pulsanti. Il nuovo stato
sostituisce il precedente, azzerando anche i controlli rimossi. NEUTRAL conserva
layout e conteggi e azzera assi, valori e maschera; prima del primo STATE è valido.
Analogico e digitale sono indipendenti: PRESSED non deduce una pressione da VALUE.

TEXT accetta tutti gli scalari Unicode validi, anche NUL, TAB, CR, ESC, DEL e C1.
Rifiuta sequenze troncate, overlong, surrogate, continuation isolate e valori
oltre U+10FFFF. Non concatena frammenti UTF-8 incompleti. Il testo non è STR;
TEXTCOPY mantiene la lunghezza esplicita e non aggiunge terminatore.
Non inviarlo indiscriminatamente a TERMINAL UTF8: quel profilo ammette soltanto
LF fra i controlli. La demo conta TEXT senza stamparne i controlli.

## Stati

| ST | Significato |
|---:|---|
| 0 | Successo. |
| 1…5 | Stati gateway OS per INTEREST; maschera >3 restituisce 1 senza invio. |
| 256 | Endpoint/opcode non gestito; SOURCE non viene letto. |
| 257 | Lunghezza payload o capienza di copia errata. |
| 258 | UTF-8 malformato. |
| 259 | Layout, conteggi, flag o maschera gamepad non validi. |
| 260 | Puntatore nullo per dati non vuoti. |
| 261 | Capacità di 64 tasti simultanei superata. |
| 262 | TEXTCOPY senza ultimo DECODE TEXT riuscito. |

BUFFER deve indicare almeno LENGTH byte leggibili; OUT almeno CAPACITY byte
scrivibili. La libreria controlla null e lunghezze dichiarate, non la validità
della memoria: l'ABI non offre protezione/allocazioni automatiche. Null è ammesso
per payload o copia vuoti. In presenza di più errori l'ordine dei controlli nel
sorgente determina lo stato. I buffer interni non sono un'interfaccia pubblica.
ARRAY permanenti: 718 byte (64 chiavi U16, RX 255, TEXT 255, 8 assi, 32 valori),
più scalari e stack. Il testo è una copia singola, non una coda di messaggi.

## Demo e file

`../../06_EXAMPLES/INPUT/INPUTDEMO.cepr` e `.project` sono i sorgenti. La demo
usa anche VECTOR e un solo EVENT AWAIT, anche per le capabilities VECTOR;
non chiama VECTOR QUERY. Prima delle capabilities conserva l'input e accetta Esc.
Gli altri endpoint sono contati da ON_OTHER: applicazioni DATA/audio devono
sostituirlo con gestori propri. Non è un dispatcher con code in background.

La demo disegna una linea dal centro, cancella VECTOR al primo frame valido,
muove l'estremo con frecce/mouse/rotella/primi due assi e cambia colore con
spazio/pulsante primario/primo pulsante gamepad. Le frecce avanzano una volta per
pressione; il doppio DOWN non ripete il movimento. Un NEUTRAL riporta al centro.
Esc termina, stampa contatori e INPUTDEMO OK; View → TERMINAL mostra il prompt.
Le anomalie capabilities e SYSTEM/ERROR producono rispettivamente codice 300/301.
Dopo il ritorno la scena resta visibile, secondo il contratto del client.

READY include PASTE, BIN (7581 byte), ASM, progetto SDK e workspace con le due
librerie. Caricalo dal client 0.6.1 RC2 KEYBOARD della Complete 1.9.2 STABLE e usa `INPUTDEMO RUN` in LINKTERM.
Vedere `../../08_RELEASE_VALIDATION/USER_SMOKE.md` per la prova sul Tang.

Test ripetibili in `../../08_RELEASE_VALIDATION/input_checks`: 306 eventi,
23 gruppi ISA UART/TCP simulati, 14 vettori host e 8 tracce receiver PASS.
I formati sono verificati contro Protocol 1.1 STABLE, INPUT POINTER 0.1.0 STABLE
e INPUT GAMEPAD 0.1.0 STABLE della Complete 1.9.1. Il 27 ottobre l'utente ha confermato il funzionamento con il client 0.6.1 RC1.
La logica della RC2 del client è identica; l'utente ha poi confermato entrambe le suite integrate con «funzionano».

Requisito tastiera: KEY_DOWN e KEY_UP, spazio HID 0x002C e ALL_KEYS_UP al cambio
di focus. La demo usa un passo per nuova pressione, senza autorepeat. Muovi la
linea dal centro per vedere il colore e tieni fermo il mouse mentre provi le frecce.
