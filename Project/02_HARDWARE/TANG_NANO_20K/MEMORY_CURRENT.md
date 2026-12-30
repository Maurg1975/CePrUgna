# Memoria Tang Nano 20K · 3.9.0 STABLE

Il 29 dicembre 2026 è cambiata la logica del bus in `cpu16_r4a32_transport_system_ctx.v`. Il core, il firmware e la mappa restano invariati. Per usare la correzione sulla scheda serve una nuova compilazione Gowin.

| Regione | Intervallo | Uso |
|---|---|---|
| BRAM | 0x00010000–0x0001EFFF | OS, ABI, stato TIMER |
| Stack Shell BRAM | 0x0001F000–0x0001FFFF | Shell |
| Arena SDRAM | 0x01000000–0x017DEFFF | Moduli M5/CPM6 e memoria dinamica |
| Gap riservato | 0x017DF000–0x017DFFFF | Separazione software, canary |
| Stack moduli SDRAM | 0x017E0000–0x017FFFFF | 128 KiB |

Il servizio TIMER aggiunge 2.602 byte all'OS in BRAM. L'arena SDRAM non si riduce.
CPM6 supporta immagini maggiori di 64 KiB; restano le regole di stack e loader
documentate nella suite 2.3.0. Il gap non è una protezione hardware.

## Verifica degli accessi a cavallo di due regioni

Una parola a 0x0001FFFF deve scrivere solo il byte basso. Il vettore OS a
0x00010000 deve rimanere intatto. A 0x0000FFFF il secondo byte deve raggiungere
0x00010000, mentre a 0xFFFFFFFF la lettura prosegue nella ROM a zero.

Il bus separa i due byte negli ultimi indirizzi della ROM, del workspace e
della BRAM applicativa, prima di SDRAM, stream e timer e alla fine dello
spazio a 32 bit. Il core riceve una sola conferma. Il costo è un ciclo in più
per queste parole oltre alle eventuali attese, con due bit di controllo e un
registro da otto bit per ricomporre le letture. Gli accessi ordinari conservano
il numero di cicli precedente. SDRAM e periferiche gestiscono già internamente
il limite superiore delle proprie finestre.

### Simulazione

Dalla cartella Project con Python 3 e Icarus Verilog 12 in Bash, eseguire
i comandi seguenti. Il file di prova rimane fuori dal progetto di sintesi.

```bash
hw=02_HARDWARE/TANG_NANO_20K/UART
out=$(mktemp -d)
python3 -B 03_OS/CURRENT_EVENTS/03_TOOLS/cpu16r4a32_isa3.py asm \
    --base 0x10000 "$hw/tests/boundary.asm" -o "$out/boundary.bin"
iverilog -g2012 -Wall -s tb_boundary -o "$out/test.vvp" \
    -y "$hw/rtl" "$hw/tests/tb_boundary.v"
(cd "$out" && vvp test.vvp)
```

Il banco di prova invia il programma al loader CPR4, attende `R4 OK` e
controlla anche puntatori a 32 bit, lettura di un immediato, attese, stream,
timer e reset. Per la SDRAM simula i dati sui pin e controlla la maschera
di scrittura. Il risultato finale atteso è `PASS memory boundaries`.

### Prova fisica via UART

La conferma fisica di `R4 OK` riguarda la configurazione precedente. Sulla variante solo UART la simulazione verifica lo stesso risultato. Per ripetere il test sulla scheda segui [le istruzioni UART](UART/LEGGIMI.txt). Dopo il caricamento di `UART/tests/boundary.bin`, attendi `R4 OK`, premi S2, attendi `READY` e scegli **Boot included OS**. Il programma sostituisce l'applicazione in RAM. Salva prima il lavoro.
