# DATATX 0.1.0 RC1 — endpoint DATA

Invia un oggetto binario dal Tang al browser usando EVENT ABI 0.9 nella sessione
LINKTERM dell'OS. Importa `DATATX.cpl.json` e aggiungi `USE DATATX 0` al progetto.
`DATA` è già il namespace integrato di VAR/ARRAY/SET: il nome DATATX evita un
conflitto senza cambiare il linguaggio. Il profilo wire resta DATA 0.1, endpoint 4.

Questa versione implementa **un trasmettitore**, con un solo trasferimento attivo
per istanza della libreria collegata. La ricezione browser → Tang resta compito
di un ricevitore applicativo; il caricamento moduli del client/OS è già indipendente.

## Ricezione e proprietà della sessione

Il programma mantiene un solo `EVENT AWAIT` e passa i payload a `DATATX DECODE`.
La libreria non attende eventi, non legge il trasporto, non apre/chiude LINK e non
costruisce header o checksum LINK. Ogni CHUNK invia al massimo un blocco e ritorna:
l'applicazione decide quando inviare il successivo e come gestire gli altri eventi.
Non affiancare lettori filtrati ENDPOINT RECEIVE/QUERY che possono consumare STATUS.

1. Conserva o rigenera gli stessi byte immutabili fino alla conclusione. Calcola
   il CRC dell'intero oggetto, anche quando ne ritrasmetti solo una parte.
2. Esegui RESET all'inizio di un nuovo RUN/sessione; assegna un ID U16 non zero.
3. BEGIN invia id e lunghezza U32. Attendi READY tramite AWAIT → DECODE.
4. Se STATE è 2, parti da OFFSET e invia CHUNK di 1…249 byte; controlla sempre ST.
5. Dopo l'ultimo byte invia COMMIT e attendi COMPLETE o un altro STATUS.
6. Su RESUME, riparti da OFFSET con gli stessi dati e invia di nuovo COMMIT.
7. STATE 4 indica successo; STATE 5 è un errore del ricevitore, leggibile con REMOTE.
   Su annullamento/errore locale chiama ABORT, controlla ST e ritorna al prompt.

BEGIN e COMMIT richiedono STATUS; **non c'è un ACK per ogni CHUNK**. Il successo
di PUBLISH/CHUNK indica che il gateway OS ha inviato il frame, non che il browser
ha accettato i byte. COMPLETE conferma l'oggetto verificato nel ricevitore del
browser: il salvataggio su disco avviene solo quando l'utente preme Scarica DATA.

RETURN conserva LINKTERM. SYSTEM/CLOSE è gestito dall'OS e può interrompere AWAIT
senza passare dal cleanup CePr; il client corrente azzera i servizi alla chiusura.
SYSTEM/ERROR è consegnato all'applicazione e richiede una scelta esplicita.
RESET è solo locale: per abbandonare un trasferimento ancora attivo invia ABORT
prima di RESET. Non riutilizzare subito lo stesso ID se possono esserci STATUS
arretrati; DATADEMO usa un nuovo ID a ogni RUN e salta lo zero.

## API pubblica — 16 funzioni

Tutte le chiamate sono nel namespace DATATX. ST, ID, EP, OP, LENGTH dei blocchi e
i getter di stato sono U16. SOURCE è un indirizzo U32; gli ARRAY sono ammessi.
TOTAL, OFFSET, CONFIRMED e CRC sono U32. Gli indirizzi devono riferire almeno
LENGTH byte accessibili: CePr non protegge la memoria grezza.

| Chiamata | Contratto |
|---|---|
| `RESET` | Azzera stato, ID, contatori e accumulatore CRC. Nessun frame. |
| `BEGIN ST ID TOTAL CRC32` | ID 1…65535, totale 0…4294967295. Invia BEGIN e passa a stato 1 solo con ST=0. Nessuna allocazione proporzionale al totale. |
| `CHUNK ST SOURCE LENGTH` | Solo stato 2; 1…249 byte e non oltre TOTAL. Copia in un buffer privato da 255 byte; avanza OFFSET solo con ST=0. |
| `COMMIT ST` | OFFSET deve essere TOTAL, stato 2 o 3. Invia il CRC dichiarato in BEGIN e passa a stato 3. |
| `ABORT ST` | Negli stati 1/2/3 invia ABORT; con successo passa a 6. Negli altri stati è un no-op con ST=0. Non attende risposta. |
| `DECODE ST EP OP SOURCE LENGTH` | Interpreta esclusivamente DATA/STATUS di 7 byte per il trasferimento attivo. Valida prima di modificare lo stato. Non invia frame. |
| `STATE V` | Stato locale 0…6, descritto sotto. |
| `ID V` | ID del trasferimento; 0 dopo RESET. |
| `TOTAL N` | Lunghezza totale dichiarata, U32. |
| `OFFSET N` | Prossimo offset da inviare; può arretrare su RESUME. |
| `CONFIRMED N` | Prefisso confermato da READY/RESUME/COMPLETE; non avanza con il solo invio di CHUNK. |
| `REMOTE V` | Ultimo STATUS accettato; 65535 se nessuno. Errori locali/eventi estranei non lo cancellano. |
| `RETRIES N` | Numero di RESUME accettati, inclusi duplicati; saturo a 65535. Non è un limite automatico. |
| `CRCRESET` | Azzera il solo calcolo CRC (stato interno FFFFFFFF). |
| `CRCUPDATE ST SOURCE LENGTH` | Accumula 0…65535 byte, anche su più chiamate. Con LENGTH=0 è ammesso SOURCE=0. |
| `CRC VALUE` | CRC32 finale U32; non modifica l'accumulatore, quindi consente aggiornamenti successivi. |

CRCRESET/CRCUPDATE/CRC sono indipendenti dal CRC dichiarato in BEGIN. BEGIN non
azzera l'accumulatore. RESET invece lo azzera. Il CRC non viene ricalcolato sui
soli blocchi ritrasmessi: l'applicazione deve fornire quello dell'intero oggetto.
CRC32/ISO-HDLC: polinomio riflesso EDB88320, init/xorout FFFFFFFF, stringa vuota 0,
`123456789` → CBF43926, `CePrUgna` → E4A2F7AF. Sul wire tutti gli interi sono LE.

| STATE | Significato / uscita |
|---|---|
| 0 | Inattivo, dopo RESET. |
| 1 | BEGIN inviato: attende READY, REJECTED o BUSY. |
| 2 | Invio consentito; anche dopo RESUME. |
| 3 | COMMIT inviato: attende esito. |
| 4 | COMPLETE accettato; oggetto verificato dal ricevitore. |
| 5 | STATUS negativo accettato; vedi REMOTE. |
| 6 | ABORT inviato con successo. |

È possibile un nuovo BEGIN dagli stati 0/4/5/6. Uno stato attivo rifiuta BEGIN.
RESUME deve indicare un offset non oltre TOTAL né oltre quanto già inviato, e
non inferiore al prefisso già confermato. I RESUME duplicati sono ammessi.
COMPLETE/CRC_MISMATCH richiedono un precedente COMMIT e offset=TOTAL, anche se
nel frattempo un RESUME accodato ha riportato lo stato a 2. READY duplicato è
un errore di fase. Un STATUS per un ID diverso/inattivo è non gestito.

## Risultati locali e STATUS del ricevitore

| ST locale | Significato |
|---|---|
| 0 | Chiamata accettata. Per DECODE controllare comunque STATE/REMOTE. |
| 1…5 | Errore restituito dal gateway EVENT OS; vedere ABI 0.9. |
| 256 | Evento non gestito o STATUS di un trasferimento diverso/inattivo. |
| 257 | STATUS con lunghezza diversa da 7. |
| 258 | Operazione non consentita nello stato corrente. |
| 259 | ID zero. |
| 260 | Puntatore nullo per una lunghezza non nulla. |
| 261 | Dimensione CHUNK fuori da 1…249. |
| 262 | Offset/lunghezza incongruenti, oppure COMMIT prima della fine. |
| 263 | Codice STATUS riservato, maggiore di 7. |
| 264 | STATUS valido sul wire ma inatteso nella fase corrente. |

Gli errori locali e gli eventi non gestiti lasciano invariato lo stato pubblico
del trasferimento. L'errore di un invio non fa avanzare OFFSET o STATE.

| REMOTE | Significato |
|---|---|
| 0 READY | Apertura accettata, offset 0. |
| 1 COMPLETE | Oggetto completo, offset TOTAL. |
| 2 RESUME | Riprendere dall'offset richiesto. |
| 3 REJECTED | BEGIN rifiutato, offset 0. |
| 4 BUSY | Ricevitore occupato, offset 0. |
| 5 CRC_MISMATCH | CRC errato, offset TOTAL; ricevitore scarta l'oggetto. |
| 6 UNKNOWN_TRANSFER | Trasferimento non riconosciuto, offset 0. |
| 7 FAILED | Ricezione fallita, offset 0. |

Uno STATUS negativo ben formato produce DECODE ST=0 e STATE=5. ABORT dopo
REJECTED/BUSY non invia nulla: evita di cancellare un trasferimento già esistente
con quell'ID. Dopo COMPLETE il client non conserva una transazione attiva:
ritentare COMMIT dopo aver perso COMPLETE può ottenere UNKNOWN_TRANSFER. La
libreria consente il ritentativo esplicito, ma non promette consegna «exactly once».

## Demo e limiti

DATADEMO invia 1024 byte: `byte[i] = (19 + 73*i) mod 256`, CRC32 **32289109**,
SHA-256 `e051d1007607de494c073da3c29903d6c0abfee7a4c0609f560a340a1947b470`.
READY/PASTE, BIN e workspace sono in `READY/`; il sorgente è in
`../../06_EXAMPLES/DATA/DATADEMO.cepr`. La demo usa blocchi da 160 byte e invia
questa piccola sequenza prima di tornare ad AWAIT. Esc è elaborato alla successiva
attesa, non durante un blocco; non è una dimostrazione di streaming interattivo.
Il limite di 16 RESUME è una scelta della demo; al diciassettesimo interrompe.

La libreria non introduce timer: se manca READY/COMPLETE, la demo resta in attesa
e permette Esc. Non dichiara automaticamente riuscito un trasferimento senza
COMPLETE. I ricevitori e i produttori di oggetti grandi devono concordare una
politica di scheduling, timeout e retry adatta al loro trasporto/applicazione.
Gli altri eventi vengono contati, non gestiti come servizi completi dalla demo.

Il client 0.6.1 RC2 integrato nella Complete 1.9.2 STABLE riceve un oggetto alla
volta, massimo **1 MiB**, e mantiene il link di download per l'ultimo completato.
Salvalo prima di completare un altro oggetto. Il totale U32 del protocollo non
amplia questo limite del client. La libreria non alloca l'oggetto: è responsabilità
dell'applicazione mantenerlo o rigenerarlo identicamente per la ripresa.

La verifica software usa OS e moduli compilati nel modello ISA e il ricevitore
JavaScript corrente. Il 28 ottobre 2026 l'utente ha confermato «Funziona»;
la suite è consolidata come 1.12.0 STABLE con gli stessi artefatti DATATX.
Trasporto e singoli casi non sono specificati; nessuna nuova prova indipendente.
Vedi ../../08_RELEASE_VALIDATION/USER_ACCEPTANCE_DATA_2026-10-28.md.
