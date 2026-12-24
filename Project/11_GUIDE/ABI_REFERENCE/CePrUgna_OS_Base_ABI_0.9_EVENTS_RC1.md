# Base ABI 0.9 — eventi gestiti

ABI major 0, minor 9, feature disponibili `0x07FF`. Nuovo bit EVENTS `0x0400`,
insieme a ENDPOINT `0x0200`. I moduli generati richiedono `0x060F` e ABI 0.9.
Formato modulo CPM5, ISA e indirizzi dei gateway precedenti restano invariati.

| Gateway | Indirizzo | Ingresso | Uscita |
|---|---|---|---|
| EVENT_NEXT | `0x10108` | A0 buffer; R2 capacità 0..255 | R0 endpoint; R1 opcode; R3 lunghezza; R2 stato |
| EVENT_SEND | `0x1010C` | A0 payload; R0 endpoint; R1 opcode; R2 lunghezza | R2 stato |
| EVENT_INTEREST | `0x10110` | R0 maschera 0..3 | R2 stato |

A2 e A3 preservati. A0/A1 e R0..R3 sono volatili salvo risultati documentati.
Il chiamante deve fornire memoria valida; l'ABI non è un sistema di protezione
della memoria. Il compilatore controlla tipo, capienza dell'array e valori.

## Ricezione

EVENT_NEXT blocca fino al prossimo frame completo valido, in ordine di arrivo,
senza filtro per endpoint/opcode. INPUT, TEXT, DATA, AUDIO e risposte grafiche
sono consegnati al modulo attivo. Un SYSTEM/ERROR (0/3, payload 6 byte) viene
consegnato come evento informativo. Gli altri SYSTEM restano dell'OS:
CLOSE valido produce ACK e abbandono non locale a RAW; controllo malformato o
non pertinente viene ignorato. Checksum/header errati usano il parser di risincronizzazione.

L'OS esegue un solo modulo per volta. Riutilizza il buffer RX come una mailbox
di un frame, senza una seconda coda statica. Capacità insufficiente: stato 2,
endpoint/opcode e lunghezza richiesta disponibili, nessuna copia e frame
trattenuto. Una chiamata successiva con buffer sufficiente riceve lo stesso
frame. Non vengono letti altri byte prima del suo consumo.

| Stato | Significato |
|---|---|
| 0 | Operazione completata |
| 1 | Argomento fuori intervallo; nessun accesso al flusso |
| 2 | Buffer corto; EVENT_NEXT conserva il frame, R3 contiene la dimensione |
| 4 | Sessione LINK non disponibile |
| 5 | Usato da EP_RECV/CONSOLE: un evento è trattenuto da EVENT_NEXT; consumarlo prima |

Per stato 1/4 EVENT_NEXT restituisce endpoint, opcode e lunghezza zero.
Il testo già parzialmente letto da CONSOLE viene consegnato per la parte residua.
L'INPUT trattenuto dal vecchio EP_RECV è recuperabile con EVENT_NEXT. Dopo la
consegna CONSOLE non rilegge i medesimi byte. Un RET scarta un evento residuo del
programma, conservando INPUT/TEXT per la shell. Non mischiare ricezioni senza
aver risolto uno stato 2: CONSOLE ed EP_RECV rispondono 5 senza sovrascriverlo.

Questa mailbox non è una coda in background e non introduce affidabilità
illimitata: il modulo deve tornare alla ricezione abbastanza spesso. I crediti
PCM, DATA/RESUME e la limitazione dei produttori input restano necessari. Non
sono introdotti scheduler, timeout di AWAIT o un servizio multitasking.

## Invio

EVENT_SEND accetta endpoint **3..255**, incluso DATA 4. SYSTEM 0, INPUT 1 e TEXT 2
non sono inviabili da questo gateway. Opcode/lunghezza 0..255; flag LINK 0.
Framing e checksum sono dell'OS. TERMINAL riusa convalida UTF-8 e tracciamento
del cursore di ENDPOINT. CONSOLE viene scaricata prima delle operazioni endpoint.
Non si aprono o chiudono sessioni. Il modulo DATA deve gestire protocollo,
identificatore, offset e CRC del proprio oggetto; LOAD della shell resta distinto.

EP_SEND/EP_RECV a 0x10100/0x10104 restano compatibili con ABI 0.8, inclusi il
filtro che scarta frame non corrispondenti e lo stato 3 per input CONSOLE.
Per eventi asincroni usare AWAIT e fare il dispatch nel programma.

## Interesse input e ciclo di vita

EVENT_INTEREST emette l'estensione OS **SYSTEM/0x10**, payload U16 little-endian:
bit0 pointer, bit1 gamepad; 0 disattiva entrambi, 3 abilita entrambi. Nessun ACK.
Il messaggio è sul medesimo flusso ordinato; framing LINK VERSION=1 invariato.
Non è una nuova revisione dei profili INPUT. Un client precedente può ignorare
l'estensione: per questi LAB interattivi usare il client 0.6.1 KEYBOARD abbinato.

L'OS emette automaticamente interesse 0 sul RET quando necessario e azzera lo
stato transitorio nei recuperi. Il client scarta gli input in coda con una
generazione distinta da quella della sessione, verificata al momento della
scrittura: nessun riavvio LINK è necessario. Tastiera INPUT/TEXT resta disponibile
senza sottoscrizione. Esc è INPUT/KEY_DOWN con usage USB-HID 0x29.

Il client silenzia i servizi audio e disattiva input su CLOSE/disconnessione.
Un BREAK fisico non equivale a un CLOSE confermato: dopo il recupero RAW del
target, riallineare il client con disconnessione/riconnessione come nel percorso
di recupero precedente. I LAB audio inviano STOP/STOP_ALL/RESET_SYNTH prima di RET.

## Sintassi CePr

```text
EVENT AWAIT BUFFER CAPACITY ENDPOINT OPCODE LENGTH STATUS
EVENT PUBLISH ENDPOINT OPCODE BUFFER LENGTH STATUS
EVENT INTEREST MASK STATUS
```

BUFFER deve essere BYTE ARRAY; valori e destinazioni U16/BYTE, quattro
destinazioni di AWAIT distinte. Un buffer da 255 byte può contenere qualsiasi
payload LINK. Il compilatore rifiuta la combinazione STREAM + EVENT/ENDPOINT.
Il dispatcher rifiuta l'esecuzione dei nuovi moduli da RAW prima dell'ingresso.

Aggiornamento documentale del 27 ottobre 2026: Complete 1.9.2 STABLE abbina il
client 0.6.1 RC2 KEYBOARD. Pressione/rilascio e spazio fisico sono corretti;
OS e ABI restano invariati. La prova di integrazione è in
../../08_RELEASE_VALIDATION/USER_SMOKE.md (dalla cartella ABI_REFERENCE).
