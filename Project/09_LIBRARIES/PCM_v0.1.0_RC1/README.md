# PCM 0.1.0 RC1

Libreria CePr per inviare campioni **PCM unsigned 8 bit, mono**, tramite AUDIO
endpoint 7, opcodes 1…9. Importa `PCM.cpl.json` e aggiungi `USE PCM 0`.
Richiede EVENT ABI 0.9 e LINKTERM. Il programma possiede **un solo EVENT AWAIT**:
PCM non riceve, non attende, non introduce timer e non apre o chiude LINK.

Un'istanza gestisce un solo flusso PCM e ne deve essere l'unico produttore.
SOUND e SYNTH usano servizi distinti sullo stesso endpoint: non consumano i
crediti PCM e non vengono fermati da PCM STOP/FLUSH.

## Flusso applicativo

1. RESET azzera lo stato locale. STOP può arrestare eventuale PCM precedente.
2. REQUEST invia GET_CAPABILITIES. Ricevi nel ciclo AWAIT, passa EP/OP/buffer/
   lunghezza a DECODE e verifica ST=0, KIND=1, READY=1.
3. CONFIG richiede frequenza di campionamento e finestra del buffer. ST=0
   conferma soltanto l'invio attraverso l'OS; STATE diventa 1.
4. Attendi CONFIG_STATUS: KIND=2, STATUS=0. Leggi RATE e BUFFER effettivi.
   STATE=2: i crediti non sono ancora disponibili.
5. Attendi il primo CREDIT, pari alla finestra effettiva. STATE=3 permette SEND.
   Precarica alcuni blocchi entro i crediti disponibili, poi invia START.
6. Continua lo stesso AWAIT; ogni CREDIT valido permette altri invii. SEND
   scala i crediti soltanto se EVENT PUBLISH riesce e incrementa la sequenza.
7. Dopo l'ultimo blocco, attendi DRAINED=1 prima di STOP e RETURN. Nel ricevitore
   corrente i crediti tornano quando il worklet consuma i campioni del blocco;
   non misurano il momento fisico di uscita dagli altoparlanti.
   Esc può eseguire STOP immediatamente; RETURN conserva la stessa LINKTERM.

La demo applica questo flusso e non usa un tempo fisso per indovinare la fine.
START/STOP/FLUSH non hanno ACK PCM: il loro ST è lo stato del gateway locale.
Il produttore non deve usare ENDPOINT RECEIVE/QUERY accanto al ciclo EVENT,
perché una ricezione filtrata può consumare crediti o input destinati al programma.

## API — 30 funzioni

Tutti i valori sono U16, salvo SOURCE (indirizzo U32; ARRAY ammesso). SEND
legge LENGTH byte; CAPACITY è la capacità dichiarata dal chiamante. DECODE
richiede almeno LENGTH byte leggibili e non modifica il buffer. Il controllo
del puntatore nullo non protegge l'intera memoria indirizzata.

| Chiamata nel namespace PCM | Contratto |
|---|---|
| `RESET` | Azzera capacità, flusso e ultimo evento locale. Non invia frame né ferma il suono. |
| `REQUEST ST` | Invia 7/1 vuoto; mantiene eventuali capacità già note. |
| `CONFIG ST RATE BUFFER` | Richiede capacità e STATE=0. Formato U8 mono, FLAGS=0; invia 7/3, 8 byte. |
| `SEND ST SOURCE LENGTH CAPACITY` | Richiede STATE 3 o 4; invia sequenza U16 seguita da 1…BLOCKMAX campioni, entro CAPACITY e CREDIT. |
| `START ST` | Richiede STATE 3 o 4; invia 7/7 e passa a STATE=4 se l'invio riesce. Ammesso anche senza dati precaricati. |
| `STOP ST` | Invia 7/8 anche senza capacità; dopo invio riuscito invalida il flusso locale e richiede una nuova CONFIG. |
| `FLUSH ST` | Invia 7/9; stessa invalidazione locale di STOP. |
| `DECODE ST EP OP SOURCE LENGTH` | Interpreta CAP 7/2 di 16 byte, CONFIG_STATUS 7/4 di 8 byte e CREDIT 7/6 di 2 byte. Altro evento: 256. |
| `READY V` | Capacità valide memorizzate (1), oppure assenti dopo RESET (0). |
| `STATE V` | Fase del produttore, descritta sotto. Non è una misura diretta del suono. |
| `MAJOR V`, `MINOR V` | Versione annunciata; supportata major 0, minor ≥1. |
| `CLASSES MASK` | Bit 0 PCM output; altri bit conservati. |
| `FORMATS MASK` | Bit 0 PCM_U8; altri bit conservati. |
| `CHANNELS MASK` | Bit 0 mono; altri bit conservati. |
| `MAXDATA N` | Massimo annunciato di campioni per frame, 1…253; esclusi sequenza e framing LINK. |
| `MINRATE R`, `MAXRATE R` | Limiti annunciati in campioni/s (Hz). |
| `RECOMMENDED N` | Velocità sostenuta consigliata in byte PCM/s; è un'indicazione del ricevitore, non una misura del trasporto. |
| `MAXBUFFER N` | Finestra massima annunciata, 1…65535 byte. |
| `RATE R`, `BUFFER N` | Parametri effettivi dell'ultima CONFIG accettata; zero quando il flusso locale è inattivo. |
| `BLOCKMAX N` | MAXDATA memorizzato per la configurazione corrente; non cambia con refresh CAP successivi. |
| `CREDIT N` | Byte PCM attualmente inviabili; zero prima del primo grant. |
| `SEQUENCE N` | Numero del prossimo blocco; incremento modulo 65536 dopo invio riuscito. |
| `OUTSTANDING N` | Byte inviati ancora non riaccreditati; zero prima del grant iniziale. |
| `DRAINED V` | 1 se STATE≥3 e tutti i byte inviati sono stati riaccreditati. 0 prima della negoziazione o con dati pendenti. |
| `KIND K` | Ultimo evento valido: 0 dopo RESET, 1 CAP, 2 CONFIG_STATUS, 3 CREDIT. |
| `STATUS S` | Codice peer dell'ultimo CONFIG_STATUS; leggere dopo DECODE ST=0 e KIND=2. |
| `DELTA N` | Valore dell'ultimo CREDIT valido, prima della saturazione; leggere con KIND=3. |

Tutti i campi multibyte sul wire sono little-endian. Il compilatore e l'OS
gestiscono ABI, header e checksum LINK. PCM prepara soltanto i payload.
La libreria implementa il formato obbligatorio U8 mono: un campione è un byte,
128 rappresenta lo zero, 0 il fondo scala negativo, 255 quello positivo.

## Stato, crediti e confine fra riproduzioni

| STATE | Significato |
|---|---|
| 0 | Flusso locale inattivo; CONFIG consentita se READY=1. |
| 1 | CONFIG inviata, attesa di CONFIG_STATUS. |
| 2 | CONFIG accettata, attesa del grant iniziale completo. |
| 3 | Configurato e utilizzabile; START non ancora inviato. |
| 4 | START inviato; il ricevitore può riprodurre il flusso. |

CAP valida major/minor, presenza di PCM/U8/mono, MAXDATA 1…253, frequenze
nonzero ordinate e finestra nonzero. Un refresh aggiorna le capacità e KIND;
non modifica il flusso corrente. CONFIG memorizza i limiti per validare la
risposta effettiva anche se arriva un altro CAP nel frattempo.

CONFIG_STATUS positivo richiede formato 1, canali 1, RESERVED=0, RATE nel
range memorizzato e BUFFER nonzero entro il massimo. I valori effettivi
possono differire da quelli richiesti: il chiamante deve controllarli quando
il proprio contenuto dipende da una frequenza precisa. Un rifiuto con
RESERVED=0 è riportato anche per codici remoti nonzero sconosciuti e lascia
STATE=0. Nessun campione viene inviato automaticamente.

Il primo CREDIT deve uguagliare BUFFER. I successivi sono additivi e saturano
a BUFFER; la saturazione precede la somma per evitare overflow U16. Il costo
di SEND è LENGTH byte: sequenza e framing non consumano crediti. STATE=4 non
prova da solo che il dispositivo audio sia attivo. DRAINED=1 può essere vero
anche prima di aver inviato campioni: l'applicazione deve sapere di avere
concluso la propria sequenza prima di usarlo come condizione di fine.

**STOP/FLUSH richiedono una nuova CONFIG nel contratto della libreria.**
Il protocollo remoto conserva la configurazione, arresta il rendering,
scarta le code, ripristina la finestra e azzera la sequenza. Non invia però
un ACK distinto o un identificatore di generazione. La libreria invalida
quindi la propria contabilità dopo l'invio riuscito e riattende CONFIG_STATUS
e grant iniziale per riutilizzare il flusso. Le capacità restano memorizzate.

Crediti/configurazioni fuori fase producono 269 senza modificare lo stato.
L'applicazione può ignorare vecchie risposte durante il cleanup e la nuova
negoziazione; PCMDEMO lo fa prima dell'accettazione della configurazione.
Il wire non identifica ogni grant né correla le risposte a una generazione:
servono un produttore unico e consegna ordinata. Non è possibile riconoscere
ogni duplicato tardivo plausibile; la saturazione non è un meccanismo di deduplica.

DECODE è atomico sui payload invalidi e sulle risposte fuori fase. Gli invii
che falliscono lasciano invariata la contabilità pubblica. RESET è solo
locale: usarlo al confine di sessione/esecuzione insieme al cleanup appropriato.
Il buffer interno TX è condiviso dall'istanza; le chiamate non sono rientranti.

## Codici locali ST

| Codice | Significato |
|---|---|
| 0 | Operazione valida; per un invio non equivale a un ACK remoto. |
| 1…5 | Stato restituito dal gateway EVENT OS. |
| 256 | Evento non gestito. |
| 257 | Lunghezza di CAP, CONFIG_STATUS o CREDIT errata. |
| 258 | CONFIG senza capacità. |
| 259 | Versione del profilo non supportata. |
| 260 | Puntatore nullo. |
| 261 | CAP incoerente o senza PCM/U8/mono. |
| 262 | Frequenza richiesta fuori dal range. |
| 263 | Buffer richiesto zero o oltre il massimo. |
| 264 | LENGTH zero o oltre BLOCKMAX. |
| 265 | CAPACITY inferiore a LENGTH. |
| 266 | Credito insufficiente: non viene inviato alcun campione. |
| 267 | SEND/START prima del grant iniziale o dopo STOP/FLUSH. |
| 268 | CONFIG_STATUS positivo incoerente, o RESERVED nonzero. |
| 269 | CONFIG_STATUS/CREDIT fuori fase. |
| 270 | CONFIG con un flusso già pendente o configurato: prima STOP/FLUSH. |
| 271 | Grant iniziale diverso dalla finestra accettata. |

Codici peer CONFIG_STATUS: 1 payload, 2 formato, 3 canali, 4 frequenza,
5 buffer, 6 flags. Il client corrente usa 2 anche con audio non abilitato.
Premere **ABILITA AUDIO** prima della prova. Un rifiuto valido produce
DECODE ST=0, KIND=2 e STATUS nonzero.

## Ricevitore corrente e limiti

Il client 0.6.3 STABLE, incluso nella Complete 1.9.3 RC1 e nella
Development 1.15.1 RC1, annuncia 8000…48000 Hz,
MAXDATA=240, RECOMMENDED=8000, MAXBUFFER=4096 e PCM_U8 mono. L'intervallo
8000…48000 è quello del ricevitore integrato; il tester storico del profilo
annunciava un minimo diverso. La libreria usa sempre le capacità ricevute.

8000 Hz è il riferimento per UART 115200 8N1; una frequenza accettata superiore
non garantisce che il trasporto sostenga il flusso. I crediti proteggono il
buffer, ma non garantiscono da soli assenza di vuoti udibili se il produttore
o il trasporto non sono abbastanza veloci. Non ci sono retry o timeout nascosti.

Nel client attuale CONFIG rifiutata può conservare una configurazione remota
precedente, mentre il testo del profilo descrive il ricevitore come non
configurato. La libreria richiede STOP/FLUSH prima della riconfigurazione,
quindi quel caso non lascia una vecchia riproduzione gestita ancora attiva;
dopo un rifiuto impedisce SEND/START fino a una nuova negoziazione riuscita.
Questo contratto evita di dipendere dal comportamento differente del rifiuto.

I numeri di sequenza diagnosticano discontinuità: il ricevitore accetta un
blocco altrimenti valido e riprende da sequenza ricevuta+1. Non sono ACK o
richieste di ritrasmissione. STOP/FLUSH/CONFIG invalidano nel client i callback
audio e i crediti accodati della generazione precedente.

## PCMDEMO 0.1.1

`PCMDEMO RUN` invia **60 blocchi da 240 byte**, U8 mono a **8000 Hz**, finestra
3840 byte. Precarica sedici blocchi (480 ms), poi avvia la riproduzione. La sequenza
contiene tre sinusoidi campionate, **250, 500 e 750 Hz**, da 0,6 s ciascuna;
durata dei campioni **1,8 s**. I valori sono 96…160, ampiezza digitale di picco
0,25 rispetto allo zero 128. Non è una previsione del volume percepito.

La demo controlla capacità, frequenza effettiva 8000 e buffer almeno 3840.
Non supera i crediti e attende la restituzione dell'intera finestra dopo
l'ultimo blocco. Poi STOP, `PCMDEMO OK` e stesso prompt LINKTERM.
**Esc** interrompe anche una negoziazione o attesa di credito e produce
`PCMDEMO CANCELLED`. STOP viene inviato all'inizio e alla fine.

Errori demo: 300 requisiti/parametri insufficienti, 301 SYSTEM/ERROR,
302 rifiuto del peer (REMOTE riporta il codice); altri errori locali mantengono
il proprio ST. Tutti terminano con cleanup e RETURN. Gli eventi estranei
non diventano nuove code. Se mancano risposte o crediti, Esc resta disponibile;
non c'è timeout automatico.

SYSTEM/CLOSE appartiene all'OS e può abbandonare il comando senza il cleanup
CePr: l'OS risponde ACK, il client azzera i servizi e si torna a RAW. L'uscita
normale della demo usa RETURN nella stessa LINKTERM; il vecchio AUDIOLAB nel
profilo storico rimane un riferimento e aveva una sessione propria.

Sorgenti: `../../06_EXAMPLES/PCM/`. BIN, PASTE, ASM, progetto SDK e workspace
completo: `READY/`. Prova manuale: `../../08_RELEASE_VALIDATION/USER_SMOKE.md`.
Le verifiche software includono i binari reali nel modello ISA, il ricevitore
con il kernel AudioWorklet reale e AudioContext/porte/clock simulati, oltre alla
successione SOUND/SYNTH/PCM nella stessa LINKTERM. Il PCM del client corrente è
stato confermato dall'utente su UART ed Ethernet il 30 ottobre 2026. La nuova
coppia di suite attende soltanto la verifica breve di integrazione documentata.


## Motore e documentazione attuali

Un AudioWorklet mantiene coda e fase continue fra pacchetti; il ricampionamento è
lineare, non un filtro hi-fi. Il client applica 25 ms iniziali, restituisce i crediti
al consumo e invalida le risposte delle generazioni precedenti. Senza worklet
CONFIG viene rifiutata con stato 2 e il log indica PCM non disponibile.
PCM CONFIG e SUMMARY riportano engine=worklet. UNDERRUN conta tratti vuoti quando
arrivano nuovi dati; zero non certifica la qualità fisica dell'uscita audio.
Le cronologie complete RC1/RC2/RC3 e le versioni passate di questo README
non sono incluse nella copia CLEAN; restano i sorgenti e i test correnti.
