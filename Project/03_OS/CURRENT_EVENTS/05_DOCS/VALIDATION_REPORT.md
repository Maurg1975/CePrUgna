# Verifica EVENTS RC1 — 19 ottobre 2026

**OS 0.13.0, client 0.6.0, SDK e nove LAB: prove software PASS.**
Al 19 ottobre, data delle prove software descritte di seguito, il collaudo
fisico della RC era ancora da eseguire. Aggiornamento del 21 ottobre: è ora
registrato il riscontro funzionale positivo sul Tang/TCP (verbale storico del 20 ottobre 2026, non incluso) con
Browser Client 0.6.0 RC2 DIAG, riferito dall'utente per la sequenza eseguita da
LINKTERM. Quel verbale distingue il log parziale dalla conferma successiva.
Le tabelle seguenti conservano gli esiti software originali.

| Verifica | Risultato |
|---|---|
| Regressioni OS originali | 14 gruppi PASS |
| API/flussi ENDPOINT compatibili | 8 gruppi PASS |
| API/flussi EVENTS | 7 gruppi PASS |
| Replay endpoint originali | 44 verifiche, 20 segmenti PASS |
| Compilatore ENDPOINT | 8 casi negativi; 9 moduli legacy byte-identici |
| Compilatore EVENTS | 9 casi negativi; ABI/PIC/gateway; 2 casi IF/ELSE PASS |
| Browser Chromium | 8 suite, 92 gruppi PASS |
| Servizi endpoint, Node.js | 1 suite, 4 gruppi PASS |
| Ricostruzione OS e nove LAB | Identici ai binari confezionati |
| Vecchio OS 0.12.0 | Rifiuta un modulo ABI 0.9 al LOAD, senza registrarlo |

## Percorso completo su UART e TCP modellati

Chromium esegue HTML/JS del client; il modello ISA esegue i binari CPR4, OS e
LAB. Il bootstrap parte dal BIN scelto dall'utente. I moduli attraversano il
loader DATA, CRC32, SUM16 e controllo CPM5/ABI. Non si sostituiscono i programmi
target con risposte preregistrate nelle prove CPU/browser.

AUDIOLAB, SOUNDLAB e SYNTHLAB completano configurazione, esecuzione e arresto
dei rispettivi servizi Web Audio. POINTERLAB riceve eventi del mouse browser;
GAMEPADLAB riceve uno stato Gamepad API controllato dal test. Entrambi producono
scene VECTOR 0.2 valide e terminano con il vero percorso Esc dalla vista VECTOR.
DATALAB trasferisce 1024 byte con CRC32 corretto e recupera un blocco perso
tramite RESUME. Sono controllati prompt successivo, stessa sessione LINK,
assenza di CLOSE/RAW impliciti, disattivazione input e cancellazione delle
scritture pendenti anche senza cambiare la generazione della sessione.

Restano PASS i flussi originali RAW/STREAM/CONSOLE, giochi e bootstrap, oltre a
VECTORLAB/RASTERLAB/TERMLAB gestiti con output indipendenti e persistenti.
CLOSE è ancora posseduto dall'OS e richiede la conferma prevista dal protocollo.

Browser Chromium 134.0.6998.35. Percorso EVENTS:
5,323,934 istruzioni / 570 scambi UART;
5,329,582 istruzioni / 510 scambi TCP.
I risultati per corsia e i log delle nove suite sono inclusi nel client.

## Casi limite e compatibilità

I test API coprono eventi intercalati senza filtro, SYSTEM/ERROR, payload da
255 byte, buffer corto e ritentativo, stato 5 sulle API compatibili quando
un evento è trattenuto, TEXT parzialmente consumato, INPUT già pendente,
argomenti non validi, DATA in uscita, interesse input, checksum errato,
RET e CLOSE su entrambe le corsie. Le precedenti prove coprono anche BREAK,
overrun, layout cursore, UTF-8 e registro moduli.

I test dei servizi verificano crediti PCM, recupero del numero di sequenza,
query che conservano la configurazione, codici di rifiuto dei profili,
completamento SOUND, ADSR/bend/fine SYNTH, reset e callback obsolete, maschere
input e ricevitore DATA limitato a un oggetto da 1 MiB. Le cinque librerie
codec di profilo restano byte-identiche alle rispettive distribuzioni STABLE.

Corretta nel compilatore una fusione di IF complementari che ignorava ELSE:
ora non si applica quando un ramo ha ELSE. Le nove fixture legacy restano
byte-identiche e i tre LAB ENDPOINT correnti conservano ABI 0.8 e binari identici.

## Integrità e limiti

OS: 23454 byte, SUM16 0x5EA8, SHA256
`fa7e11116b1b1845f7cef8ee9a28dc6fd13908b33d8ccf016bc371b5042aa6a0`.
Regione moduli libera: 37986 byte. Il gioco
RUSSIANGAME originale (37559 byte) entra con margine
di 427 byte prima dell'allineamento. Resta
caricabile anche la combinazione legacy VECTORLAB + TERMLAB + TRISGAME +
RASTERLAB, 37956 byte allineati.

Il client include la stessa copia completa dell'OS con sorgenti e toolchain.
Checksum per tutti i file e manifest descrivono gli artefatti confezionati.
Le suite STABLE rimangono invariate; questa distribuzione è standalone RC1.

Il modello CPU è funzionale: trasmissione immediata e FIFO illimitate. Queste
prove non verificano timing RTL, sintesi, elettronica, latenza W5500, qualità
acustica o periferiche gamepad reali. Chromium headless usa un Gamepad API
simulato: la sua implementazione nativa termina il processo in questo ambiente
anche con una pagina minima. È una limitazione della prova; il client mantiene
l'API browser standard. Web Audio è eseguito, ma il suono non è ascoltato.

EVENT AWAIT è sincrono, senza timeout o coda in background. I produttori input
sono limitati/coalescenti; crediti PCM e DATA/RESUME restano necessari. BREAK
senza CLOSE richiede il riallineamento del client descritto nel piano fisico.
Il DATALAB legacy con checksum intenzionalmente corrotto rimane una fixture;
il nuovo DATALAB prova un trasferimento gestito valido e recuperabile.

Ripetizione: comandi nel README OS, incluso validate_endpoint_traces.js;
nel client `python tests/run_all.py` con Python Playwright, Chromium e Node.js.
Il piano fisico completo resta in PHYSICAL_TEST_PLAN.md nell'OS e
HARDWARE_TEST_PLAN_EVENTS_RC1.md nel client; il nuovo verbale specifica il
perimetro del riscontro acquisito. BUILD_REPORT.json conserva lo stato al
momento della build; consultare il manifest di release per lo stato corrente.
