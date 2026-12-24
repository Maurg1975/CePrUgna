> Corrente: OS 0.15.0 STABLE, identico alla RC2 accettata sul Tang.
> Vedere `../STABLE_PROMOTION_2026-11-07.md` per il perimetro della prova.

> Aggiornato alla RC2: il contratto resta quello introdotto nella RC1.
> Correzione della lettura dopo Invio: `TIMER_RC2_STARTUP_FIX.md`.

# TIMER nativo — rivalutazione e contratto della RC1

La scelta migliore dopo l'estensione SDRAM è mantenere l'interfaccia TIMER e
spostare il servizio nell'OS. La libreria `TIMER 0.1.0 STABLE` continua a
funzionare senza ricompilazione; non serve una terza libreria con una seconda
gestione del tempo.

## Perché cambiare

| Soluzione | Orologio e gestione | Conseguenza |
|---|---|---|
| TIMER remoto precedente | Browser, con messaggi LINK | Scadenze soggette alla pianificazione del browser e alla coda del trasporto |
| LOCTIMER precedente | COUNT Tang, scheduler copiato nel modulo | Il programma deve chiamare POLL; un EVENT AWAIT bloccante non lo esegue |
| TIMER nativo RC1 | COUNT Tang, scheduler residente OS | Un solo EVENT AWAIT gestisce timer, input e risposte degli altri endpoint |

La scarsità precedente riguardava la convivenza di OS e moduli nella BRAM.
Ora i moduli e il loro stack usano SDRAM: i 2.602 byte aggiuntivi del servizio
non riducono l'arena SDRAM. L'OS rimane nella BRAM, dove è veloce e ha spazio.
Non è necessario spostare anche il codice del timer nella SDRAM.

Gli endpoint SOUND/VECTOR/RASTER mantengono il loro compito. Questo cambiamento
non risolve da solo buffering audio, sincronizzazione audio/video o jitter del
browser nella riproduzione. MUSICDEMO resta fuori da queste distribuzioni.

## API e compatibilità

- OS 0.15.0 TIMER RC1, ABI 0.11; `GET_ABI_INFO` R3 bit `0x0800` indica il servizio.
- Gli indirizzi dei gateway ABI precedenti sono invariati.
- `EVENT PUBLISH 8` e `ENDPOINT SEND 8` sono instradati al servizio locale.
  Non emettono frame TIMER su UART/TCP. Gli altri endpoint seguono il percorso
  precedente. I frame TIMER ricevuti dalla rete non vengono consegnati da AWAIT.
- REQUEST=1, CAPABILITIES=2, ARM=3, CANCEL=4, CANCELALL=5, STATUS=6 invariati.
- CAPABILITIES: 12 byte, versione 0.2, 8 timer, flags 7. I due bit preesistenti
  restano; bit 2 identifica l'orologio locale. Delay minimo 1 ms, periodo minimo
  20 ms, massimo delay/periodo 60.000 ms. Intervalli originali conservati.
- STATUS: 10 byte, id/evento/stato/riservato, sequenza U32, missed U16;
  REJECTED=0, ARMED=1, FIRED=2, CANCELLED=3. Errori di protocollo 1..7 invariati.
- Il risultato ABI immediato 0 significa richiesta accettata. Stato **6** significa
  coda risposte piena: nessuna mutazione, drenare con AWAIT e riprovare. Le librerie
  esistenti già restituiscono questo stato al chiamante.
- AWAIT mantiene la convenzione R0=endpoint, R1=opcode, R2=stato, R3=lunghezza.
  Un buffer piccolo restituisce stato 2 e mantiene esattamente l'evento.
- RECEIVE tipizzato su endpoint 8 usa lo stesso inbox. Un opcode diverso resta
  in attesa con stato 5; AWAIT può consumarlo. Il risultato resta R0=lunghezza.

Gli attuali binari CePr che importano TIMER dichiarano la dipendenza LINK per
come il compilatore esistente classifica EVENT. Mantengono quindi il loro
preflight LINKTERM. Il kernel supporta anche RAW: `TIMERRAW.asm` mostra un
modulo nativo che richiede ABI 0.11 e feature `0x0800` senza dichiarare LINK.
In RAW AWAIT restituisce 4 se non ha timer o risposte da attendere e non consuma
i byte di console. Il compilatore e la libreria non sono stati alterati per
eliminare automaticamente una dipendenza che altri eventi potrebbero richiedere.

## Scheduling e proprietà

Otto slot, coda FIFO di sedici risposte ai comandi, un evento mantenuto per
buffer insufficiente. Nessuna allocazione dinamica, nessuna coda di tick.
Le risposte precedono le scadenze; la scansione delle scadenze ruota tra gli
otto timer. AWAIT alterna eventi locali e frame remoti quando entrambi sono
disponibili, preservando l'ordine relativo dei frame remoti.

COUNT a `0xFFFFFF10` è il contatore a 1 MHz già presente. La lettura
high/low/high evita campioni incoerenti. I confronti modulari gestiscono il
rollover U32. Un timer attivo richiede un passaggio allo scheduler almeno ogni
`2^31` microsecondi, circa **35 minuti e 47 secondi**; un programma che occupi
la CPU più a lungo senza AWAIT esce dal contratto.

Le scadenze periodiche conservano la fase originale. Un ritardo produce un solo
FIRED e il numero di scadenze saltate, saturato a 65.535. Il calcolo usa divisione
binaria in 32 passi, non un ciclo per ogni tick perso. La sequenza U32 avanza
modulo 2^32. La consegna di un one-shot disattiva il suo slot.

CANCEL disattiva il timer e invalida l'eventuale FIRED ancora trattenuto per quel
timer; le risposte ai comandi già accettati mantengono l'ordine. Una nuova ARM
su un one-shot completato invalida il FIRED precedente non ancora letto.
CANCELALL svuota timer, risposte e evento locale mantenuto. RET del comando,
CLOSE, errore LINK, BREAK e riavvio ripuliscono tutto automaticamente.
Le risposte dei timer non sopravvivono al comando che le ha create.

Il servizio è **cooperativo**, non un interrupt né uno scheduler di processi.
Misurare il tempo con COUNT non implica eseguire codice applicativo esattamente
alla scadenza. Il programma riceve FIRED quando torna ad AWAIT/RECEIVE. Un frame
LINK già iniziato deve terminare prima di consegnare un timer; un frame troncato
può ritardare l'attesa fino al recupero con BREAK. Questo limite del parser
esistente è esplicito, non è stata introdotta una seconda lettura concorrente.
Anche scritture console bloccanti o altro codice lungo possono ritardare la
consegna. Per garanzie hard real-time servirebbe un lavoro separato su IRQ,
preemption e parsing non bloccante, non giustificato da questa migrazione.

## Librerie

`TIMER 0.1.0 STABLE` diventa l'interfaccia ordinaria al servizio OS: sorgenti,
pacchetto e binario TIMERLAB originale sono conservati byte per byte.
`LOCTIMER` resta disponibile per codice che vuole deliberatamente polling
diretto o compatibilità con OS precedenti; non è più necessaria per integrare
timer e altri eventi. Il TIMER del browser resta disponibile per i vecchi OS,
ma con questo OS non riceve richieste TIMER e non determina il tempo target.

## Verifica

`04_TESTS/test_native_timer.py` esegue le vere istruzioni dell'OS e i binari
TIMERLAB originale, TIMEROSLAB e TIMERRAW su modello ISA3 con clock MMIO
controllabile e mappa SDRAM CPM1. Copre aritmetica, letture coerenti, rollover,
coalescenza, limiti, rifiuti, coda piena, buffer piccoli, equità, RAW, cleanup e
UART/TCP. `test_stack_cpm1.py` conserva le prove dei 128 KiB e overflow.
I test endpoint/eventi/input/reentry coprono i percorsi condivisi modificati.
Sono prove software funzionali: non misurano throughput reale, latenza fisica
o jitter e non equivalgono all'accettazione sul Tang.
