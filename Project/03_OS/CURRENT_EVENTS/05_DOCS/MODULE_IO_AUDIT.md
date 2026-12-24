# Audit I/O dei moduli

Il catalogo JSON separa esplicitamente `current` e `legacy/reference`. Il bit
STREAM 0x0010 seleziona il percorso legacy; ENDPOINT 0x0200 richiede LINK;
EVENTS 0x0400 abilita le nuove API. Le versioni correnti sono queste:

| Modulo | Byte | SUM16 | ABI / feature |
|---|---:|---|---|
| AUDIOLAB_v0.2.0_EVENTS_RC1 | 2829 | 0x2EE1 | 0.9 / 0x060F |
| DATALAB_v0.2.0_EVENTS_RC1 | 2050 | 0x0F61 | 0.9 / 0x060F |
| GAMEPADLAB_v0.2.0_EVENTS_RC1 | 2705 | 0x2E12 | 0.9 / 0x060F |
| POINTERLAB_v0.2.0_EVENTS_RC1 | 3766 | 0x7308 | 0.9 / 0x060F |
| RASTERLAB_v0.3.0_ENDPOINT_RC1 | 13861 | 0x6755 | 0.8 / 0x020F |
| SOUNDLAB_v0.2.0_EVENTS_RC1 | 1860 | 0x17DF | 0.9 / 0x060F |
| SYNTHLAB_v0.2.0_EVENTS_RC1 | 2966 | 0xA6D2 | 0.9 / 0x060F |
| TERMLAB_v0.2.0_ENDPOINT_RC1 | 3797 | 0xF582 | 0.8 / 0x020F |
| VECTORLAB_v0.3.0_ENDPOINT_RC1 | 3481 | 0xABFE | 0.8 / 0x020F |

Le versioni originali dello stesso namespace sono binari distinti. Non si
assegnano comportamenti in base al solo nome del comando. Le fixture di
regressione originali restano byte-identiche alla release precedente.
