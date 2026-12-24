# Flussi correnti — OS 0.13.0 EVENTS / Browser Client 0.6.3 STABLE

LINK è la sessione dell'OS; gli endpoint coesistono al suo interno. Il programma
possiede l'unico ciclo di ricezione EVENT AWAIT quando usa gli eventi. Le librerie
preparano o interpretano payload e non aprono sessioni né ricevono di nascosto.

| Azione | Gestione | Ritorno |
|---|---|---|
| RAW → LINKTERM | Apertura esplicita della shell LINK | LINKTERM |
| LINKTERM → modulo gestito | Stessa sessione, servizi dell'OS | Stesso prompt LINKTERM |
| LINKTERM → gioco CONSOLE | CONSOLE instradata su TERMINAL | Stesso prompt LINKTERM |
| RAW → modulo che richiede endpoint | Rifiuto del comando | RAW |
| LINKTERM → STREAM legacy | CLOSE/ACK, SUSPEND, byte stream | RESUME/CAPS, LINKTERM al RET |
| RAW → STREAM legacy | Byte stream diretto | RAW |
| RAW/CLOSE esplicito da LINKTERM | Chiusura confermata dall'OS | RAW |
| CLOSE durante AWAIT | ACK e abbandono del comando da parte dell'OS | RAW |
| BREAK/errore RX | Recupero target e riallineamento se necessario | RAW |

La scelta dipende dalle feature del modulo. RAW resta disponibile per console,
recupero e STREAM; non occorre attraversarla fra i programmi gestiti. View cambia
la vista locale. TERMINAL/VECTOR/RASTER mantengono stati indipendenti dopo RET/CLOSE;
i clear inviati dalle demo sono operazioni esplicite del rispettivo endpoint.
UART e TCP si usano a turno: la sessione conserva il trasporto fino al rilascio.

| Famiglia | Contratto applicativo | Cleanup normale |
|---|---|---|
| TERMINAL / VECTOR / RASTER | Operazioni sul rispettivo endpoint | RETURN conserva LINKTERM |
| INPUT | Tastiera/TEXT; INTEREST esplicito per pointer/gamepad | Interesse disabilitato al ritorno |
| DATATX | BEGIN/CHUNK/COMMIT e STATUS; invio Tang → browser | COMPLETE, poi RETURN; Esc può annullare |
| SOUND | PLAY/STOP e stati delle voci | STOPALL delle sole voci SOUND |
| SYNTH | CONFIG/NOTEON/NOTEOFF/BEND e stati | RESET_SYNTH delle sole voci SYNTH |
| PCM | CONFIG_STATUS, grant iniziale, dati e crediti | DRAINED, STOP e RETURN; Esc interrompe |

Il client invia KEY_DOWN/KEY_UP e ALL_KEYS_UP ai confini previsti; spazio è
anche un tasto fisico. Pointer/gamepad richiedono INTEREST dell'applicazione.
Le risposte asincrone sono invalidate al cambio sessione. CLOSE esplicito rimane
gestito dall'OS e provoca il cleanup dei servizi nel client.

PCM usa un AudioWorklet continuo. Il credito torna dopo il consumo dei campioni
del blocco nel motore, non come misura del momento fisico di uscita dagli altoparlanti.
STOP/FLUSH remoto conserva la configurazione senza ACK separato; la libreria PCM
invalida lo stato locale e richiede nuova CONFIG prima del riuso. SOUND, SYNTH e
PCM mantengono cleanup indipendenti. ABILITA AUDIO è necessario per attivare il contesto.

DATATX gestisce un oggetto attivo per istanza; il ricevitore limita l'oggetto a
1 MiB e conserva l'ultimo download. Non è inclusa una libreria DATA browser → Tang.
Nessun timeout, retry o ricezione implicita viene introdotto dalle librerie.

## STREAMTEST

STREAMTEST RUN è diagnostica RAW: invia sette byte e attende quattro byte.
Quando compare RAW scrivi abc nel campo e premi SEND una volta: il client aggiunge
CR, quindi invia 61 62 63 0D. Al RET l'OS riprende LINKTERM. Senza input resta
in attesa. CLOSE/ACK e SUSPEND di questo percorso non chiudono TCP/WebSocket.

## Distribuzione e collaudo

Complete 1.9.3 RC1 abbina OS/firmware invariati e client 0.6.3 STABLE.
Development 1.15.1 RC1 fornisce editor, otto librerie endpoint e demo in READY.
Il PCM della 1.15.0 STABLE è stato confermato dall'utente su UART ed Ethernet.
La nuova coppia attende la verifica breve di integrazione; cronologia e verbali
precedenti restano separati dalle istruzioni attuali.
