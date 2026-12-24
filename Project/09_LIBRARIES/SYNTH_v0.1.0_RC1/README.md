# SYNTH 0.1.0 RC1

Sintesi con inviluppo ADSR, pan stereo, note, variazione d'intonazione e rumore.
Importa `SYNTH.cpl.json` e aggiungi `USE SYNTH 0`. Il profilo è SYNTH 0.1,
endpoint AUDIO 7, opcodes 48…55. Richiede EVENT ABI 0.9 e LINKTERM.

Il programma possiede **un solo EVENT AWAIT**. La libreria prepara i payload e
interpreta gli eventi ricevuti dal chiamante: non riceve, non attende, non apre
o chiude LINK e non usa STREAM. ST=0 di un invio indica successo del gateway OS;
la conferma del ricevitore arriva successivamente tramite STATUS.

## Flusso

1. RESET azzera lo stato locale. REQUEST invia GET_SYNTH_CAP.
2. Nel ciclo AWAIT passa EP, OP, buffer e lunghezza a DECODE. Capacità valide:
   ST=0, KIND=1, READY=1. Controlla le feature necessarie al programma.
3. Prepara 8 byte di inviluppo con ENVELOPE, poi invia CONFIG per una voce
   inattiva. Attendi CONFIGURED prima di NOTEON.
4. Attendi STARTED. SUSTAIN segnala la fine di attacco e decadimento; BEND_DONE
   conclude una variazione d'intonazione. Continua nello stesso ciclo AWAIT.
5. NOTEOFF avvia il rilascio: RELEASED, poi ENDED. La configurazione rimane
   disponibile; puoi inviare un nuovo NOTEON o riconfigurare la voce inattiva.
6. Prima di RETURN completa il rilascio oppure usa STOPALL per arrestare
   immediatamente tutte le voci SYNTH. RETURN conserva il prompt LINKTERM.

STOPALL corrisponde a RESET_SYNTH: cancella anche le configurazioni remote,
non ferma SOUND o PCM, può produrre zero o più STOPPED e non ha ACK aggregato.
RESET è invece soltanto locale e non ferma il suono. Non mescolare ricezioni
filtrate ENDPOINT RECEIVE/QUERY con il ciclo EVENT del programma.

## API — 25 funzioni

Tutti i valori sono U16, salvo frequenze e indirizzi U32. ENV indica almeno
8 byte leggibili; TARGET almeno 8 byte scrivibili. SOURCE di DECODE indica
almeno LENGTH byte leggibili. Gli array sono ammessi al posto degli indirizzi.
La memoria non è protetta: il controllo del puntatore nullo non verifica
l'estensione di un buffer. I payload ricevuti non vengono modificati.

| Chiamata nel namespace SYNTH | Contratto |
|---|---|
| `RESET` | Azzera capacità, ultimo evento e osservazioni. Nessun frame. |
| `REQUEST ST` | Invia 7/48, payload vuoto; mantiene eventuali capacità precedenti. |
| `ENVELOPE ST TARGET A D S R` | Scrive quattro U16 little-endian: attacco, decadimento, sostegno, rilascio. A/D/R in ms; S=0…255. Non richiede capacità. |
| `CONFIG ST ID SOURCE ENV PAN` | Richiede capacità. Sorgenti 1 square, 2 triangle, 3 saw, 4 sine, 5 white noise. Invia 7/50, 10 byte. |
| `NOTEON ST ID FREQUENCY VELOCITY` | Richiede capacità; frequenza U32 in mHz (440000=440 Hz), velocity 0…255. Invia 7/51, 6 byte. |
| `NOTEOFF ST ID` | Invia 7/52, un byte, anche senza capacità. Il ricevitore verifica che la voce sia attiva e non già in rilascio. |
| `BEND ST ID CENTS RAMP` | Richiede capacità; cents con segno, rampa in ms. Invia 7/53, 5 byte. È relativo alla frequenza iniziale della nota. |
| `STOPALL ST` | Invia 7/55 vuoto anche senza capacità. Arresto immediato di SYNTH e cancellazione delle configurazioni remote. |
| `DECODE ST EP OP SOURCE LENGTH` | Interpreta 7/49 CAP di 20 byte e 7/54 STATUS di 4 byte. Altro evento: ST=256. |
| `READY V` | 1 dopo CAP valido; 0 dopo RESET. |
| `MAJOR V`, `MINOR V` | Versione annunciata; supportata major 0, minor ≥1. |
| `SOURCES MASK` | Bit 0 square, 1 triangle, 2 saw, 3 sine, 4 white noise. |
| `VOICES N` | Numero di voci 1…255; ID validi 0…N−1. Nessun limite locale fisso a 8. |
| `FEATURES MASK` | Bit 0 ADSR, 1 pan, 2 bend, 3 eventi di ciclo vita, 4 white noise. |
| `MINFREQ F`, `MAXFREQ F` | Limiti U32 in mHz per oscillatori. |
| `MAXENVELOPE V`, `MAXBEND V`, `MAXRAMP V` | Limiti U16 per tempi ADSR, valore assoluto del bend e tempo di rampa. |
| `KIND K` | 0 dopo RESET, 1 CAP, 2 STATUS. Leggerlo dopo DECODE ST=0. |
| `VOICE V`, `EVENT E`, `STATUS S` | Ultimo STATUS valido; leggere quando KIND=2. |
| `STATE V ID` | Ultimo evento positivo osservato, 0 se sconosciuto; 65535 se ID≥255 o fuori dalle capacità note. |

Il confine pubblico del compilatore usa U16/U32. Perciò **PAN e CENTS sono U16
contenenti la rappresentazione a 16 bit con segno**: −64=`0xFFC0`, −127=`0xFF81`,
−700=`0xFD44`. PAN ammette 0…127 oppure `0xFF81`…`0xFFFF`; `0xFF80` (−128)
non è valido. CENTS ammette −32768…32767, ulteriormente limitati da MAXBEND.
Usa le costanti esadecimali per rappresentare valori negativi al confine API.

Esempio di preparazione, da inserire dopo CAP valido e controllo delle feature:

```text
ARRAY ENV U16 4 0
VAR ST U16 0
; Dentro una funzione; controllare ST dopo ogni chiamata.
SYNTH ENVELOPE ST ENV 80 120 160 250
SYNTH CONFIG ST 0 3 ENV 0xFFC0
; Attendere CONFIGURED nel ciclo EVENT prima di NOTEON.
```

ENVELOPE controlla puntatore e sostegno prima di scrivere, lasciando intatto
il buffer in caso di errore. I limiti A/D/R sono verificati da CONFIG rispetto
alle capacità. CONFIG richiede ADSR; pan nonzero richiede la feature pan;
white noise richiede sia la sorgente sia la feature corrispondente.

NOTEON accetta frequenza zero per noise, oppure un valore nel range CAP.
La libreria non conserva una copia delle configurazioni remote: è il ricevitore
a rifiutare zero per un oscillatore, frequenza nonzero per noise, voce non
configurata o già attiva. BEND controlla feature e limiti; il ricevitore verifica
anche voce attiva, non in rilascio e sorgente diversa dal rumore.
La feature degli eventi non è imposta dalle API d'invio: un programma che
attende SUSTAIN/ENDED deve verificarla. SYNTHDEMO lo fa.

## Stato osservato e risposte

| EVENT | Significato |
|---|---|
| 0 | REJECTED: STATUS nonzero; non modifica STATE. |
| 1 | CONFIGURED |
| 2 | STARTED |
| 3 | SUSTAIN |
| 4 | BEND_DONE |
| 5 | RELEASED |
| 6 | ENDED |
| 7 | STOPPED |

Gli eventi 1…7 richiedono STATUS=0 e un ID valido. RESERVED deve essere zero.
Un rifiuto può riportare un ID non valido, incluso 255; i codici remoti nonzero
sconosciuti sono conservati. CAP richiede almeno una sorgente nota, almeno una
voce e MINFREQ≤MAXFREQ. Bit futuri sono conservati, senza abilitarne semantiche.

DECODE è atomico: errori ed eventi estranei preservano lo stato pubblico. Un CAP
valido sostituisce le capacità, imposta KIND=1, azzera VOICE/EVENT/STATUS e
mantiene le osservazioni. Anche prima di CAP si possono interpretare STATUS
di cleanup. Le funzioni di invio non aggiornano STATE in modo ottimistico.

STATE è **l'ultimo evento positivo osservato**, non una macchina a stati completa
né una prova che il suono sia attivo o fermo. Ad esempio BEND_DONE può seguire
SUSTAIN. Un rifiuto conserva l'osservazione precedente. STOPALL non azzera
localmente le osservazioni; RESET le azzera tutte.
Non ci sono ID di richiesta/generazione sul wire: serializza le operazioni
per voce e gestisci gli eventi in ordine. Non si possono distinguere in modo
assoluto risposte vecchie identiche a quelle di una nuova esecuzione.

## Codici locali ST

| Codice | Significato |
|---|---|
| 0 | Chiamata valida; per gli invii la risposta peer è asincrona. |
| 1…5 | Stato del gateway EVENT OS; vedere ABI 0.9. |
| 256 | Evento non gestito. |
| 257 | Lunghezza CAP/STATUS errata. |
| 258 | CONFIG, NOTEON o BEND senza capacità. |
| 259 | Versione del profilo non supportata. |
| 260 | Puntatore nullo. |
| 261 | Capacità incoerenti. |
| 262 | ID voce non valido. |
| 263 | Sorgente fuori 1…5 o non annunciata. |
| 264 | Frequenza nonzero fuori range. |
| 265 | Sostegno o velocity oltre 255. |
| 266 | Attacco, decadimento o rilascio oltre MAXENVELOPE. |
| 267 | Feature richiesta assente. |
| 268 | STATUS incoerente, evento riservato o RESERVED nonzero. |
| 269 | Pan fuori −127…127. |
| 270 | Valore assoluto del bend oltre MAXBEND. |
| 271 | Rampa oltre MAXRAMP. |

Errori remoti: 1 voce, 2 sorgente, 3 inviluppo, 4 pan, 5 voce occupata,
6 non configurata, 7 frequenza, 8 payload, 9 inattiva, 10 in rilascio,
11 bend sul rumore, 12 bend/rampa. Il client usa anche 2 per CONFIG e 6 per
NOTEON se l'audio non è abilitato. Un rifiuto valido dà DECODE ST=0, KIND=2,
EVENT=0 e STATUS nonzero. Prima della prova premi **ABILITA AUDIO**.

## SYNTHDEMO 0.1.0 e client corrente

Il client 0.6.1 RC2 KEYBOARD della Complete 1.9.2 STABLE annuncia 8 voci,
SOURCES=31, FEATURES=31, 20000…20000000 mHz, MAXENVELOPE=10000 ms,
MAXBEND=2400 cents e MAXRAMP=5000 ms. Nessuna modifica al client o all'OS.

`SYNTHDEMO RUN` configura due voci, saw e sine, pan −64/+64, ADSR 80/120/160/250,
velocity 192, frequenze 261626 e 391995 mHz. Attende STARTED/SUSTAIN per entrambe,
applica +700 cents alla voce 0 in 350 ms, attende BEND_DONE, quindi rilascia
entrambe e attende RELEASED/ENDED. Segue un breve rumore: voce 0, ADSR
5/50/70/100, pan centrale, frequenza 0, velocity 128. Alla fine: SYNTHDEMO OK
e lo stesso prompt LINKTERM. Anche Esc interrompe la sequenza.

`SYNTHDEMO HOLD` configura sine 440 Hz, ADSR 50/0/255/200, pan centrale,
**velocity 224** e continua fino a Esc. Il banner riporta VELOCITY 224.
Il client applica velocity/255 × 0.18: a sostegno pieno il guadagno digitale
è circa **0.1581**, vicino a SOUNDDEMO HOLD (0.1506). Non è una previsione
del volume percepito o della lettura esatta del mixer di sistema.

RUN richiede due voci, saw/sine/noise, tutte le feature e limiti sufficienti;
HOLD richiede una voce, sine, ADSR/eventi e limiti per 440 Hz e rilascio 200 ms.
Entrambi fanno STOPALL all'inizio e alla fine e assumono quindi il controllo
dell'intera famiglia SYNTH. Una applicazione con più proprietari deve coordinare
questo arresto globale o usare NOTEOFF per le sole voci di propria competenza.

Errori demo: 300 capacità insufficienti, 301 SYSTEM/ERROR, 302 rifiuto peer
(REMOTE contiene il suo codice), 303 arresto/fine inattesa. Errori locali
mantengono il proprio codice. Tutti portano a cleanup e RETURN. Le risposte
di cleanup prima di CAP e gli eventi estranei non avviano nuove fasi.
Nessun timeout automatico: se il peer tace, Esc annulla.

SYSTEM/CLOSE può abbandonare il comando senza eseguire il cleanup CePr:
l'OS gestisce CLOSE/ACK e il client azzera i servizi della sessione.
Il profilo originale e SYNTHLAB storico restano riferimenti; questa libreria
segue il modello EVENT gestito attuale, con RETURN nella stessa LINKTERM.

Sorgenti: `../../06_EXAMPLES/SYNTH/`. PASTE/BIN/ASM/progetto SDK/workspace:
`READY/`. Test e risultati: `../../08_RELEASE_VALIDATION/synth_checks/` e
`../../08_RELEASE_VALIDATION/results/synth_*.json`.
La RC1 ha verifiche software ISA/ricevitore con UART/TCP e Web Audio simulati.
L’utente ha confermato il funzionamento il 28 ottobre 2026, segnalando HOLD
a volume basso. Questo è coerente con il guadagno 224/255 × 0.18: si conserva
il livello provato. La Development 1.14.0 STABLE mantiene gli stessi sorgenti,
CPL, demo e risultati della RC1, senza nuove prove funzionali indipendenti.
Perimetro della conferma in
../../08_RELEASE_VALIDATION/USER_ACCEPTANCE_SYNTH_2026-10-28.md.
