# Base ABI 0.8 — servizi ENDPOINT, RC1

Specifica additiva rispetto a `CePrUgna_OS_Base_ABI_0.7.txt`.
GET_ABI_INFO restituisce major 0, minor 8, feature mask `0x03FF`.
Il formato moduli resta CPM5 e il protocollo fisico resta LINK v1.

## Gateway e requisiti

| Gateway | Indirizzo fisso | Operazione |
|---|---|---|
| ABI_EP_SEND | `0x00010100` | Invia un payload in un frame della sessione OS |
| ABI_EP_RECV | `0x00010104` | Riceve il prossimo payload con endpoint/opcode richiesti |

Il bit `0x0200` dichiara la dipendenza ENDPOINT. I nuovi LAB richiedono minor 8,
feature `0x020F`. I gateway precedenti `0x10080..0x100FC`, BREAK e memoria dinamica
mantengono gli indirizzi. Il dispatcher verifica namespace, comando e arità prima
di agire sul backend. Un modulo ENDPOINT richiede LINKTERM; STREAM `0x0010` ed
ENDPOINT `0x0200` insieme producono `ERR STREAM/ENDPOINT CONFLICT` prima della chiamata.
Il compilatore impedisce già questa combinazione. Non classificare moduli dal nome.

| Registro in ingresso | Significato |
|---|---|
| R0 | Endpoint: 3 oppure 5..255 |
| R1 | Opcode: 0..255 |
| R2 | SEND: lunghezza; RECV: capacità del buffer, entrambe 0..255 |
| A0 | Indirizzo del buffer di byte |
| A2 | Link di ritorno |
| A3 | Stack |

A2/A3 sono preservati al ritorno ordinario. R0..R3 e A0/A1 sono caller-saved.
RECV restituisce R0=byte ricevuti, o lunghezza richiesta con stato 2, o 0 con
stato 1/3/4. SEND non definisce R0. R2 restituisce:

| Stato | Significato / effetto |
|---|---|
| 0 | Operazione completata localmente |
| 1 | Argomento/capacità non valido; SEND non invia il frame; RECV non legge RX |
| 2 | Payload ricevuto troppo grande: nessuna copia, frame consumato, R0=dimensione richiesta |
| 3 | Input CONSOLE in attesa: nessuna copia; input conservato per CONSOLE o per la shell |
| 4 | Backend RAW: servizio indisponibile, nessun byte di protocollo inviato/consumato |

La precondizione LINK è verificata prima degli argomenti. Il puntatore deve
indicare memoria leggibile/scrivibile per la lunghezza dichiarata; il modello
resta quello cooperativo e non protetto degli altri servizi ABI. Le scritture
di byte preservano il byte adiacente. La capacità zero è valida per frame vuoti.

## Proprietà della sessione

L'OS costruisce header, lunghezza, flags=0 e checksum SUM16; riceve e verifica
i frame; mantiene il contesto UART/TCP. Il modulo fornisce solo il payload.
SYSTEM 0, INPUT 1, TEXT 2 e DATA 4 sono riservati ai servizi OS e rifiutati da
queste due chiamate. DATA resta il binding del comando LOAD, INPUT/TEXT alimentano
CONSOLE; SYSTEM governa la sessione. Il programma non può chiudere la sessione
attraverso questi gateway. Gli endpoint 3 e 5..255 non implicano che il client
abbia tutti i ricevitori: questo client implementa TERMINAL, VECTOR e RASTER.

SEND svuota prima l'output CONSOLE eventualmente accodato per mantenere l'ordine.
Stato 0 conferma la scrittura locale, non l'accettazione semantica del peer.
Gli opcode degli endpoint restano quelli delle relative specifiche.

RECV è sincrono: attende endpoint/opcode richiesti, scarta frame non pertinenti
e frame non validi con la risincronizzazione LINK esistente. Non c'è timeout né
una coda generale degli endpoint. Una risposta non arrivata può essere interrotta
con SYSTEM/CLOSE o recupero BREAK. Non inviare richieste concorrenti che richiedano
di conservare risposte a endpoint diversi.

INPUT/TEXT interrompono l'attesa con stato 3 e restano nel buffer OS. Ulteriori
RECV ritornano 3 finché l'input non è consumato. Il programma può chiamare CONSOLE
GETKEY/GETC/READLINE, oppure ritornare e lasciare l'input alla shell. Anche i byte
TEXT già parzialmente letti sono preservati. I LAB, su stato diverso da zero,
stampano un errore e ritornano; si possono rieseguire. Non è una coda illimitata:
restano i limiti della FIFO del trasporto durante codice che non legge input.

Un SYSTEM/CLOSE vuoto durante RECV è gestito dall'OS: ACK, abbandono del comando,
prompt RAW. Nessun ritorno al codice del modulo. Integrità RX persa: recupero
RAW `ERR LINK I/O`; BREAK: recupero firmware/OS. Registro moduli e servizi
persistenti sono conservati secondo il contratto precedente. Un CLOSE in arrivo
durante codice che calcola/invia viene gestito alla successiva lettura OS.

## Coerenza TERMINAL

L'OS segue la colonna del cursore dopo WRITE_UTF8, SET_CURSOR, CURSOR_LEFT,
CURSOR_RIGHT e WRITE_NATIVE. TAB/editing CONSOLE restano allineati al ricevitore.
WRITE_UTF8 richiede un payload UTF-8 completo, valido, senza C0/C1/DEL salvo LF:
un payload errato produce stato 1 senza frame né modifica della colonna.
I movimenti orizzontali controllati verificano anche la lunghezza; applicano
clamp e wrapping come TERMINAL. Gli altri opcode sono inoltrati al peer.
CLEAR_SCREEN non sposta il cursore. Non sono inseriti home, clear o banner al RET.
TERMLAB emette esplicitamente NL al termine del proprio disegno per separare il prompt.

## CePr

```text
ENDPOINT TRANSMIT <endpoint> <opcode> <BYTE-array> <count> <status>
ENDPOINT RECEIVE <endpoint> <opcode> <BYTE-array> <capacity> <got> <status>
```

Numeri e destinazioni sono U16/BYTE; got e status devono essere distinti.
Il compilatore controlla i limiti letterali e protegge a runtime count/capacity
rispetto a min(dimensione array,255), anche per array locali. TRANSMIT/RECEIVE
sono nomi nuovi: le forme brevi STREAM SEND/RECV preesistenti restano invariate.
Il linker deduce minor/feature dai gateway usati, anche nelle librerie collegate.
Il compilatore browser precedente non conosce ENDPOINT: usare il toolchain incluso.
