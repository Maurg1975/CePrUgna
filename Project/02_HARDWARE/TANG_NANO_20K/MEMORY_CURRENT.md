# Memoria corrente — TIMER STABLE

Firmware SDRAM e progetto Gowin sono identici alla suite 2.3.0 accettata.
Non occorre riprogrammare la FPGA.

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
