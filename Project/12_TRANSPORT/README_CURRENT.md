# Connessioni · CePrUgna 3.9.0 STABLE

Il [client unico](../../CePrUgna.html) integra Virtual e USB. Per la prima programmazione della scheda segui la [guida Gowin](../02_HARDWARE/TANG_NANO_20K/UART/LEGGIMI.txt). Se usi già la configurazione solo UART collaudata puoi mantenerla.

Apri **CePrUgna.html** e premi **Connection** in alto a sinistra sotto il logo. Puoi arrivarci anche da **Tools (…) → Connection**. Le due modalità sono **Virtual · Browser** (predefinita) e **UART · USB serial**. Entrambe funzionano offline. Se hai già avviato una sessione, salva il lavoro e premi **Disconnect** per cambiare modalità.

Prima di cambiare file, profilo o indirizzo, usa **Archive and backup → Export backup**. Il browser può tenere archivi separati. Il ripristino sostituisce l’intero archivio attivo.

## Tang Nano 20K via USB

La FPGA deve essere già programmata con il sistema R4A32 e il loader CPR4. Il caricamento sostituisce l’applicazione in RAM. La programmazione della FPGA con Gowin è separata.

1. Collega la scheda via USB. Apri il client in Chrome o Edge per desktop. Libera la porta chiudendo eventuali altri terminali seriali.
2. Scegli **UART · USB serial → Connect** e seleziona la porta della scheda. Il client imposta 115200 baud, 8N1.
3. Premi **S2** sulla scheda e aspetta `READY` in **Board output**.
4. In **Boot OS · CPR4**, scegli **Boot included OS** per l’OS integrato oppure **Load .bin file** per un’immagine R4A32 compatibile da 1 a 61 440 byte. Conferma il caricamento.
5. Attendi `RUN` e, per l’OS, il prompt `>`. Premi **Open terminal**. Se l’OS è già al prompt, puoi aprire direttamente il terminale.

Per ripetere il caricamento, salva il lavoro, scegli **Connection → Close LINK** se il terminale è aperto e riparti dal punto 3. Il diagnostico autonomo `boundary.bin` scrive `R4 OK` se la prova riesce. Dopo la prova premi **S2** e ricarica l’OS.

I due [diagnostici](../02_HARDWARE/TANG_NANO_20K/UART/tests/) sono facoltativi. Salva il lavoro prima di provarli. Il comando F di SDRAMCHECK sovrascrive tutti gli 8 MiB della SDRAM.

## Verifiche

Il [collaudo della 3.9.0](../COLLAUDO390.md) usa la porta USB simulata nel modello R4A32. Include il caricamento dei diagnostici, il riavvio del sistema incluso, l'apertura del terminale e il ritorno a Virtual.

Sulla scheda fisica Maurizio ha ottenuto `SDRAM QUICK PASS` e `SDRAM FULL PASS` con SDRAMCHECK 0.1.0 RC1. Tutte e quattro le fasi della scansione degli 8 MiB sono riuscite. Al termine Maurizio ha confermato il riavvio dell'OS tramite il loader UART.

Per il diagnostico separato `boundary.bin`, Icarus Verilog ha restituito `R4 OK` simulando i pin UART a 115200 baud. Resta da documentare questo risultato sulla scheda con la variante solo UART.

I [rapporti Gowin](../08_RELEASE_VALIDATION/UART_27MHz.md) confermano la generazione del bitstream e zero violazioni sui percorsi analizzati a 27 MHz dopo il routing. I margini minimi sono +3,405 ns per il setup e +0,347 ns per l’hold. L’avviso `PR1014` sul clock resta da monitorare nelle nuove compilazioni.
