# CePrUgna su Tang Nano 20K · Verifica a 27 MHz

**Aggiornamento del 30 dicembre 2026 · Variante solo UART.**
I risultati originali precedono la 3.9.0. In questa versione la cartella
`FPGA` citata nel rapporto corrisponde a
[`02_HARDWARE/TANG_NANO_20K/UART`](../02_HARDWARE/TANG_NANO_20K/UART/).

**Risultati sulla scheda**
La Tang Nano 20K ha superato la scansione completa degli **8 MiB di SDRAM**.
Gowin conferma il rispetto dei tempi a **27 MHz** sui percorsi analizzati
dopo il routing.
La frequenza massima stimata per il clock principale è **29,733 MHz**.
Mantenere la scheda a 27 MHz e ripetere l'analisi a ogni ricompilazione.

## Prova sulla Tang Nano 20K fisica

Con `SDRAMCHECK 0.1.0 RC1` Maurizio ha ottenuto `SDRAM QUICK PASS` sulla
variante solo UART. La prova rapida comprende accessi non allineati,
controlli al limite della memoria ed esecuzione di codice dalla SDRAM.

Il 30 dicembre Maurizio ha comunicato anche l'esito della prova completa.
Il diagnostico ha scritto e riletto le 4.194.304 parole da 16 bit degli
8 MiB, prima con una sequenza di valori e poi con tutti i bit invertiti.
Le quattro fasi si sono concluse senza errori rilevati.

```text
SDRAM FULL RUNNING
PASS phase 1/4
PASS phase 2/4
PASS phase 3/4
PASS phase 4/4
SDRAM FULL PASS
```

Dopo la scansione completa Maurizio ha confermato il riavvio dell'OS
sulla scheda. La prova copre il ritorno dal diagnostico al sistema
operativo tramite il loader UART.

Il riferimento è il progetto `CePrUgna_UART.gprj` del pacchetto `33369e6`
provato da Maurizio, dispositivo `GW2AR-LV18QN88C8/I7`. La candidata
`CePrUgnaUSB_RC1.zip` mantiene identici i 14 file RTL, il progetto Gowin,
i pin, `boundary.bin` e il client. Cambia il primo commento di `uart.sdc`,
si aggiornano le istruzioni e si aggiungono un banco di prova e SDRAMCHECK,
esclusi dalla sintesi.

## Prove della candidata con il modello R4A32

In Chromium, il client estratto dallo ZIP ha caricato entrambi i binari
tramite il selettore di file e Web Serial simulata. Ha ricevuto `R4 OK` e
`SDRAM QUICK PASS`, poi ha avviato l'OS incluso. Anche il ritorno a Virtual
e l'esempio HELLO sono riusciti.

In una sessione separata del modello Python R4A32, il comando `F` ha
completato le quattro fasi con `SDRAM FULL PASS`. Un controllo indipendente
ha confrontato tutte le 4.194.304 parole da 16 bit con il valore atteso
dopo l'ultima scrittura. Questa prova verifica l'esecuzione del diagnostico
in memoria virtuale. I tempi elettrici della SDRAM fisica restano fuori
dal modello.

## Rapporti Gowin della variante provata

I 16 valori SHA-256 raccolti insieme ai rapporti corrispondono ai 14 file
Verilog e ai due file di vincoli del pacchetto `CePrUgna-USB-FPGA.zip`.
Il log di sintesi elenca gli stessi 14 sorgenti e il modulo principale
`tangnano20k_uart_top`. I rapporti indicano Gowin V1.9.12.02_SP2 a 64 bit.

| Controllo | Esito |
|---|---|
| Sintesi | Completata. I due avvisi `EX3073` riguardano le uscite inutilizzate `session_up` dell'adattatore UART e `tcp_rx_ready` del router. Il router fornisce lo stato di sessione al sistema e l'ingresso TCP è inattivo. |
| Risorse dopo il routing | 6.186 su 20.736 risorse logiche, 983 su 15.915 registri e 37 su 46 blocchi BSRAM. Restano 9 blocchi BSRAM. |
| Piedinatura | I cinque pin esterni coincidono con `uart.cst`. Il rapporto elenca anche 55 collegamenti SDRAM integrati, inclusi i 32 bit dati bidirezionali. |
| Clock | Il rapporto elenca `Clock_d` e `O_sdram_clk_d_4` fra le reti primarie. L'avviso `PR1014` segnala anche l'uso di instradamento generico per `Clock_d`, con possibile ritardo o disallineamento. Il log non individua il ramo interessato. |

La sintesi riporta `---` nel campo dei vincoli di sintesi e valuta `Clock`
a 100 MHz. La stima preliminare di 46,315 MHz e il margine di −11,591 ns
si riferiscono a quel vincolo da 10 ns. I due percorsi peggiori partono da
`SYSTEM/CORE/state_2_s0` e arrivano ai bit 13 e 14 della ROM del firmware.
Questi risultati da soli non dimostrano una violazione a 27 MHz.

## Timing Gowin dopo il routing

Il file `CePrUgna_UART_tr_content.html` identifica lo stesso dispositivo e
progetto del rapporto di place & route. L'orario coincide con la fine del
log Gowin del 29 dicembre 2026 alle 20:53:54. I sei
comandi attivi nel rapporto corrispondono a quelli del file `uart.sdc` della
variante provata. Gowin riporta 3.636 percorsi e 3.703 punti finali analizzati.

| Controllo | Margine minimo riportato | Percorso |
|---|---:|---|
| Setup, modello lento a 0,95 V e 85 °C | +3,405 ns | Stato del core verso i bit 13 e 14 della ROM del firmware |
| Hold, modello veloce a 1,05 V e 0 °C | +0,347 ns | Ricevitore UART verso il bit 2 della FIFO |
| Setup delle uscite dati SDRAM mostrate | +7,238 ns | Dai registri di uscita ai pin DQ da 17 a 31 |
| Durata minima dell'impulso | +15,320 ns | Segnale basso di 16,320 ns su un minimo di 1 ns |

Gowin conta **zero violazioni di setup e di hold**. La somma dei margini
negativi è zero per entrambi i clock. I tempi di arrivo e quelli richiesti
confermano i margini dei 25 percorsi di setup e 25 di hold stampati, entro
0,001 ns di arrotondamento. Non risultano eccezioni di timing.

Sul percorso critico il periodo disponibile è 37,037 ns. Il ritardo dati
è 33,597 ns, di cui 24,745 ns nei collegamenti. Il controllo di setup
richiede altri 0,035 ns. Il disallineamento del clock è 0,000 ns sia su
questo percorso sia su quello con il minor margine di hold. L'avviso
`PR1014` va tenuto sotto osservazione. In questa compilazione non è
associato a violazioni rilevate. Per il bitstream provato usare la stima
finale Gowin di 29,733 MHz al posto delle stime preliminari o di altri strumenti.

### Copertura della SDRAM

Gowin riconosce `SDRAMClock` invertito, a 27 MHz con fronte di salita a
18,519 ns. I vincoli di ingresso da 1 a 6 ns e di uscita da −1 a 2 ns sono
attivi. La dicitura `No timing paths to get frequency of SDRAMClock!`
indica che Gowin non ricava una frequenza massima separata per il clock
generato. Il rapporto mostra esplicitamente 15 percorsi da `Clock` a
`SDRAMClock` con margine positivo.

Le tabelle sono limitate ai 25 casi peggiori per tipo. Non mostrano il
margine specifico delle letture, dei comandi e dell'hold SDRAM, né un elenco
completo dei percorsi privi di vincoli. Nei percorsi di scrittura mostrati
il ritardo del clock di riferimento in uscita è modellato a zero. Il margine
di +7,238 ns si applica quindi a quelle scritture con i vincoli impostati.
Per conoscere i margini delle altre linee occorrono i relativi dettagli
di timing. La verifica sulla scheda è distinta dall'analisi statica.

## Risultati indipendenti

| Controllo | Esito |
|---|---|
| Icarus Verilog 12.0, caricamento CPR4 sui pin UART a 115200 baud | `READY`, `RUN`, `R4 OK`, `PASS UART 115200 CPR4` |
| Icarus Verilog, controller SDRAM a 27 MHz, CAS 2 | Superate le sei prove con ritardi di lettura interi da 1 a 6 ns, scritture parziali, accessi tra banchi, limite degli 8 MiB e refresh |
| Icarus Verilog, prova integrata del loader, CPU e SDRAM | `SDRAM QUICK PASS` con `SDRAMCHECK_v0.1.0_RC1.bin` caricato via CPR4 e ritardo di lettura di 6 ns |
| Yosys 0.52, famiglia GW2A | `check -assert` senza errori strutturali, cinque avvisi |
| nextpnr 0.11.1, seed 1, dopo il routing | 82,12 MHz stimati per il solo clock interno, 36 dei 46 blocchi BSRAM utilizzati, un avviso |
| OpenSTA 2.0.17, lettura SDC sul modello delle sole porte | Due clock e ritardi minimi e massimi su 32 ingressi e 54 uscite, comprese le linee bidirezionali |

Il percorso interno più lento segnalato da nextpnr va da
`SYSTEM.FW_WORKSPACE.bank_even.0.0` a `SYSTEM.CORE.trap_epc_DFFRE_Q_11`.
Richiede 12,177 ns su un periodo di 37,037 ns, con un margine stimato di
24,860 ns. Mantenere la frequenza della scheda a **27 MHz**.

## Avvisi e limiti

- Yosys segnala il supporto limitato per i segnali a tre stati. La netlist
  contiene tutti i 32 buffer bidirezionali della SDRAM. Gli altri quattro
  avvisi provengono da `gowin/brams_map.v` durante la mappatura delle RAM
  a un bit. Nei 32 blocchi `SP` interessati gli ingressi dati superiori
  inutilizzati sono a zero. Il controllo strutturale non prova l'equivalenza
  funzionale della netlist.
- Il nome `BACKEND_RESET.clk` indica il clock proveniente dal pin `Clock`.
  nextpnr non ha potuto usare la rete dedicata fino a `X54Y10/A3`, ingresso
  dell'invertitore che pilota `O_sdram_clk`. Il routing è terminato con
  successo. Il risultato riguarda l'implementazione di nextpnr. Non si può
  attribuire l'avviso Gowin allo stesso ramo senza ulteriori dati.
- Il parser Tcl di OpenSTA rifiutava il commento iniziale `//`. La sostituzione
  con `#` lascia identici i comandi e i ritardi. I log Gowin del pacchetto
  originale non riportano errori sul commento.
- Questa versione di nextpnr non gestisce `-waveform` e
  `create_generated_clock` del file SDC. La prova usa il CST e `--freq 27`.
  La lettura separata con OpenSTA controlla sintassi e corrispondenza delle
  porte. La simulazione SDRAM usa un modello funzionale senza ritardi di
  routing. Nessuna di queste prove misura il margine fisico della SDRAM.

## Riproduzione

Nella 3.9.0 aprire `Project/02_HARDWARE/TANG_NANO_20K/UART` e seguire
`LEGGIMI.txt` per le simulazioni. Dalla stessa cartella eseguire i
seguenti comandi per la verifica indipendente.

```sh
yosys -Q -l synth.log -p 'read_verilog rtl/*.v; synth_gowin -family gw2a -top tangnano20k_uart_top -json uart.json; check -assert; stat'
yowasp-nextpnr-himbaechel-gowin --device GW2AR-LV18QN88C8/I7 --vopt family=GW2A-18C --vopt cst=uart.cst --json uart.json --freq 27 --seed 1 --report report27.json --write route27.json >route27.log 2>&1
```

Per la prova integrata, il banco di prova `tb_sdramcheck.v` combina il
modello SDRAM e il trasferimento UART. Da `UART/tests` eseguire
`iverilog -g2005 -Wall -o run.vvp -s tb_sdramcheck ../rtl/*.v tb_sdramcheck.v`
e poi `vvp run.vvp`. Il binario di 1.943 byte è identico a quello riassemblato
dal sorgente in `08_APPLICATIONS/SDRAMCHECK_v0.1.0_STABLE`. Questa simulazione
RTL si ferma dopo la prova rapida.

## Nuove compilazioni e collaudo

1. Per ogni nuova compilazione controllare nel rapporto finale entrambi i
   clock, la copertura dei percorsi e i margini di setup e hold.
2. Per raccogliere i file esistenti, copiare `raccogli_gowin.py` accanto
   a `CePrUgna_UART.gprj` e lanciare `python raccogli_gowin.py` da quella
   cartella. La versione aggiornata include anche `_tr_cata.html` e
   `_tr_content.html` quando presenti. Esaminare i percorsi locali nei log
   prima di condividere lo ZIP. Le impronte identificano i sorgenti presenti
   al momento della raccolta.
3. Sulla scheda con la variante solo UART, documentare la sequenza S2,
   `READY`, caricamento di `UART/tests/boundary.bin`, `R4 OK`, poi S2,
   `READY`, **Boot included OS** e risposta a `HELP`. La conferma generale
   di funzionamento ricevuta per questo pacchetto è distinta dal precedente
   `R4 OK` sulla scheda e dal risultato in simulazione.
4. Per la prova facoltativa della memoria, salvare il lavoro prima di premere
   S2. Con `READY` usare **Load .bin file** per caricare il diagnostico
   SDRAMCHECK. Attendere `SDRAM QUICK PASS`, poi premere S2 e ricaricare
   l'OS. La prova rapida modifica la RAM. Il comando F sovrascrive tutti
   gli 8 MiB e non serve per la prova rapida.
