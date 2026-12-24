# SOUND 0.1.0 RC1

Libreria CePr per oscillatori SOUND sullo stesso endpoint AUDIO 7: opcodes
32…37, profilo SOUND 0.1. Importa `SOUND.cpl.json` e aggiungi `USE SOUND 0`.
Richiede EVENT ABI 0.9 e LINKTERM. Il programma conserva **un solo EVENT AWAIT**:
SOUND non riceve, non attende risposte, non apre/chiude LINK e non usa STREAM.

## Flusso applicativo

1. RESET all'inizio del programma o di una nuova sessione. È solo locale.
2. REQUEST invia GET_SOUND_CAPABILITIES; ST=0 indica invio attraverso l'OS.
3. Ricevi con EVENT AWAIT e passa EP, OP, buffer e lunghezza a DECODE.
4. DECODE ST=0 e KIND=1 indicano capacità valide memorizzate; READY diventa 1.
5. PLAY invia una voce con frequenza in **milliHertz**: 440000 significa 440 Hz.
6. Continua lo stesso ciclo AWAIT: KIND=2 identifica uno STATUS; leggi VOICE,
   EVENT e STATUS. STARTED, ENDED e STOPPED sono conferme del ricevitore.
7. Prima di RETURN arresta le voci di tua competenza con STOP o STOPALL.
   RETURN conserva LINKTERM; SYSTEM/CLOSE resta gestito dall'OS.

Gli eventi estranei producono ST=256 e restano da instradare nell'applicazione.
Non aggiungere lettori filtrati ENDPOINT RECEIVE/QUERY a fianco di questo ciclo:
possono consumare risposte audio o input destinati al programma.

ST=0 di PLAY/STOP non significa che la voce sia già avviata/arrestata. Le chiamate
di invio non modificano lo stato osservato delle voci: lo aggiorna soltanto DECODE
con uno STATUS valido. STOP di una voce inattiva può produrre STOPPED; STOPALL
può produrre zero o più STATUS e non ha una conferma aggregata da attendere.

## API — 20 funzioni

Tutte le chiamate sono nel namespace SOUND. ST e gli altri valori sono U16,
salvo FREQUENCY, MINFREQ e MAXFREQ (U32), e SOURCE (indirizzo U32; ARRAY ammesso).
Il buffer ricevuto resta proprietà del chiamante e non viene modificato.
Per gli indirizzi grezzi, la memoria accessibile deve essere almeno LENGTH byte.

| Chiamata | Contratto |
|---|---|
| `RESET` | Azzera capacità, ultimo evento e stati osservati. Non invia STOP né altri frame. |
| `REQUEST ST` | Invia SOUND/32, payload vuoto. Non invalida un cache già valido. |
| `DECODE ST EP OP SOURCE LENGTH` | Interpreta soltanto SOUND_CAPABILITIES (7/33, 16 byte) o VOICE_STATUS (7/35, 4 byte). |
| `READY V` | 1 dopo capacità valide, 0 dopo RESET. |
| `MAJOR V`, `MINOR V` | Versione del profilo memorizzata; questa libreria accetta major 0, minor ≥1. |
| `WAVES MASK` | Maschera U16 annunciata: bit 0 square, 1 triangle, 2 saw, 3 sine. |
| `VOICES N` | Numero di voci, 1…255. ID validi 0…N−1; nessun limite fisso a 8 nella libreria. |
| `FEATURES MASK` | Bit 0 durata finita, 1 evento di fine naturale, 2 evento STOP. |
| `MINFREQ F`, `MAXFREQ F` | Limiti U32 in mHz del ricevitore. |
| `MAXDURATION D` | Durata non nulla massima in millisecondi, U16. |
| `PLAY ST ID WAVE FREQUENCY VOLUME DURATION` | Richiede READY; valida ID, onda annunciata, frequenza, volume 0…255 e durata. Invia un solo frame di 9 byte. |
| `STOP ST ID` | Invia STOP_VOICE, payload di un byte. Senza capacità accetta 0…255; con capacità richiede ID<N. Non attende STOPPED. |
| `STOPALL ST` | Invia STOP_ALL, payload vuoto. Ammesso anche senza capacità, per cleanup. Riguarda solo SOUND. |
| `KIND K` | 0 dopo RESET, 1 per capacità accettate, 2 per STATUS accettato. |
| `VOICE V`, `EVENT E`, `STATUS S` | Ultimo STATUS accettato; usare quando DECODE ha ST=0 e KIND=2. |
| `STATE V ID` | 0 sconosciuto, 1 STARTED, 2 ENDED, 3 STOPPED; 65535 per ID≥255 o fuori dalle capacità note. |

Onda: 1 square, 2 triangle, 3 saw, 4 sine. Durata 0 significa tono continuo,
fino a STOP/STOPALL/cleanup di sessione. Una durata non nulla richiede il bit 0
di FEATURES e un valore ≤MAXDURATION. PLAY non richiede i bit END/STOP: un'app
che dipende dalle relative conferme deve controllarli. Il volume è relativo;
il guadagno e il mix effettivo sono del ricevitore.

Tutti i campi multibyte sul wire sono little-endian. Il compilatore e l'OS
continuano a gestire ABI e framing LINK; la libreria prepara soltanto i payload.

## Capacità, STATUS e osservazione

DECODE valida l'intero payload prima di modificare lo stato pubblico. Errori
locali ed eventi estranei preservano capacità, ultimo evento e osservazioni.
Le capacità richiedono almeno un'onda nota, almeno una voce e MINFREQ≤MAXFREQ.
I bit aggiuntivi delle maschere sono conservati ma non usati per nuove operazioni.
Un refresh valido sostituisce le capacità, imposta KIND=1 e azzera i campi
dell'ultimo STATUS; mantiene le osservazioni delle voci. RESET azzera tutto.

VOICE_STATUS: EVENT 0 REJECTED, 1 STARTED, 2 ENDED, 3 STOPPED. REJECTED richiede
STATUS nonzero; gli altri eventi richiedono STATUS=0. RESERVED deve essere zero.
I codici remoti nonzero sconosciuti sono conservati per il chiamante.
Un rifiuto può riferirsi anche a un ID non valido (incluso 255), quindi DECODE
lo riporta; non modifica l'eventuale voce precedente. Gli eventi non rifiutati
richiedono ID<255 e, se note, le capacità ne delimitano ulteriormente il valore.

Prima delle capacità, STATUS validi possono comunque essere interpretati:
serve anche a riconoscere risposte di cleanup ancora accodate. STATE=0 significa
**nessuna osservazione**, non prova che il ricevitore sia silenzioso. Se il peer
non invia END/STOP, le osservazioni possono restare arretrate. La libreria non
introduce richieste implicite, timeout, retry, polling o letture di trasporto.

Riprodurre un ID già attivo sostituisce la voce. Il ricevitore può inviare
STOPPED per la precedente e STARTED per la nuova. Il protocollo non ha numeri
di richiesta/generazione per voce: l'applicazione deve serializzare le operazioni
e non attribuire a STATE garanzie di correlazione che il wire non offre.

## Risultati locali

| ST | Significato |
|---|---|
| 0 | Chiamata accettata; controllare anche EVENT/STATUS per una risposta peer. |
| 1…5 | Stato restituito dal gateway EVENT OS; vedere ABI 0.9. |
| 256 | Evento non gestito. |
| 257 | Lunghezza errata di capacità o STATUS. |
| 258 | PLAY senza capacità valide. |
| 259 | Versione di profilo non supportata. |
| 260 | Puntatore nullo per un payload da decodificare. |
| 261 | Capacità incongruenti: nessuna onda nota/voce o intervallo invertito. |
| 262 | ID voce non valido. |
| 263 | Onda fuori 1…4 oppure non annunciata. |
| 264 | Frequenza fuori dall'intervallo annunciato. |
| 265 | Volume oltre 255. |
| 266 | Durata oltre il massimo annunciato. |
| 267 | Durata finita richiesta senza la feature corrispondente. |
| 268 | STATUS con evento riservato, byte RESERVED nonzero o combinazione EVENT/STATUS incoerente. |

Gli errori peer del profilo sono 1 voce, 2 onda, 3 frequenza, 4 durata,
5 PLAY malformato. Il client corrente usa anche STATUS=2 quando l'audio non
è abilitato: verificare **ABILITA AUDIO** prima di attribuirlo soltanto all'onda.
Un rifiuto peer valido ha DECODE ST=0, KIND=2, EVENT=0 e STATUS nonzero.

## SOUNDDEMO e piattaforma attuale

Il client 0.6.1 RC2 KEYBOARD della Complete 1.9.2 STABLE annuncia 8 voci,
tutte le quattro onde, feature 7, 20000…20000000 mHz e durata massima 60000 ms.
Le capacità sono interrogabili anche con audio sospeso; occorre premere
**ABILITA AUDIO** nel client per rendere possibile PLAY.

`SOUNDDEMO RUN` usa voce 0, volume 64 e quattro toni da 400 ms: square 261626,
triangle 329628, saw 391995, sine 523251 mHz. Ogni nota aspetta STARTED e poi
ENDED prima della successiva; alla fine appaiono SOUNDDEMO OK e il prompt LINKTERM.

`SOUNDDEMO HOLD` nella demo 0.1.1 usa sine 440000 mHz, volume **192** e durata 0:
**continua fino a Esc**. Il messaggio iniziale riporta `VOLUME 192`.
Nella Development 1.13.0 RC1 era impostato a 64: il client applica
`volume / 255 * 0.2`, quindi il guadagno digitale passa da circa 0.0502 a 0.1506
(tre volte l’ampiezza). Non significa tre volte il volume percepito; il livello
acustico dipende anche da sistema e diffusori. RUN conserva il volume 64.
Esc mostra SOUNDDEMO CANCELLED e restituisce lo stesso prompt. Entrambi i
comandi eseguono STOPALL all'inizio e alla fine: la demo assume il controllo
delle voci SOUND della sessione. PCM e SYNTH non vengono fermati da STOPALL.
La demo richiede tutte le onde, feature 7 e i limiti sufficienti per la sequenza,
anche in HOLD. Per ricevitori più limitati usa direttamente le API.

La demo gestisce SYSTEM/ERROR e i payload malformati con cleanup e messaggio
di errore. Un errore peer produce 302; capacità insufficienti 300, SYSTEM/ERROR
301, fine/arresto inatteso 303. Esc resta disponibile se non arrivano risposte;
non viene introdotto un timeout automatico. Gli eventi estranei sono contati,
non diventano una nuova coda o un ricevitore PCM/SYNTH.

SYSTEM/CLOSE può abbandonare il comando senza eseguire il cleanup CePr: l'OS
gestisce CLOSE/ACK e il client azzera i servizi della sessione. Il vecchio
SOUNDLAB nel profilo originale prevedeva una sessione propria; questa libreria
segue il modello EVENT gestito dell'OS corrente, con RETURN nello stesso LINK.

Sorgenti demo: `../../06_EXAMPLES/SOUND/`. Artefatti pronti e workspace: `READY/`.
I test usano codice OS/moduli reale nel modello ISA e il ricevitore JavaScript
attuale con nodi Web Audio simulati. Dopo il feedback sulla RC1 e la correzione
del volume HOLD nella RC2, l’utente ha confermato il funzionamento il 28 ottobre
2026. La Development 1.13.0 STABLE conserva esattamente questa demo 0.1.1 e
la libreria 0.1.0 RC1. Il livello osservato di circa 15% è coerente con il
guadagno del client. Perimetro della conferma in
../../08_RELEASE_VALIDATION/USER_ACCEPTANCE_SOUND_2026-10-28.md.
I risultati software restano quelli della RC2; nessuna nuova prova indipendente.
