# Moduli gestiti correnti

Caricare il PASTE, poi eseguire `NOMELAB RUN` dentro LINKTERM. Un namespace alla
volta per ciascun modulo. Tutti ritornano alla stessa sessione; pointer/gamepad
attendono Esc. I LAB audio accettano Esc oltre alla conclusione naturale.
La superficie grafica resta selezionata: View → TERMINAL mostra il prompt.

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

Sono presenti .cepr, .project, assembly generato, .bin e _PASTE.txt. I file
expected.json dei tre LAB grafici conservano i payload di riferimento.
I vecchi binari/fixture STREAM rimangono disponibili separatamente e non sono
intercambiabili con i nuovi sorgenti. DATALAB gestito trasferisce 1024 byte
(00..FF ripetuto quattro volte); il browser offre il download solo dopo CRC32 valido.
