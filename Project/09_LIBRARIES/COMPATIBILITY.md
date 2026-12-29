# Compatibilità delle librerie · 3.8.0 STABLE

Le versioni nelle direttive USE sono esatte. La tabella riassume i selettori e le schede collegati anche indirettamente. Per l’elenco completo consulta i progetti e il verificatore di ricompilazione.

| Programmi | RESOURCESELECT | RESOURCEINFO |
|---|---|---|
| EDITOR 0.10.0, DEV 0.11.0 e FILES 0.10.0 | 0.14.0 | 0.1.1 |
| FILES 0.9.0 | 0.13.1 | 0.1.1 |
| RSDEMO | 0.13.0 | 0.1.0 |
| RIDEMO | — | 0.1.0 |
| SAVEDEMO e RSCALL | 0.12.0 | — |

Per i nuovi programmi usa la combinazione di EDITOR e DEV. Il selettore 0.14.0 richiede anche FILE 0.6.1, SEARCH 0.2.0, TERMINAL 0.1.1, INPUT 0.1.0, FORM 0.2.0, LISTVIEW 0.1.0 e DIALOG 0.1.0. Per il salvataggio usa RESOURCESAVE 0.2.0. DEV 0.11.0 e FILES 0.10.0 incorporano EDITOR 0.10.0. DEV usa anche ACTIONMENU 0.1.0 e BUILD 0.4.0. Il catalogo conserva EDITOR 0.9.0 per i progetti che richiedono quella versione.

La libreria BUILD 0.3.0 rimane disponibile. BUILD 0.4.0 richiede il nuovo servizio WEB. I progetti che impiegano il client precedente devono conservare la propria versione di BUILD.

## Progetti precedenti

Sono state rimosse dalla raccolta attiva sette cartelle senza utilizzatori tra i programmi aggiornati.

- `EDITOR_v0.6.6_RC2`
- `EDITOR_v0.7.0_CRM_RC1`
- `EDITOR_v0.8.0_STABLE`
- `RESOURCESELECT_v0.10.0_RC3`
- `RESOURCESELECT_v0.11.0_CRM_RC1`
- `RESOURCESELECT_v0.11.1_RC1`
- `RESOURCESAVE_v0.1.1_STABLE`

Se un tuo progetto richiede una di queste versioni, conserva la 3.2.0 per ricompilarlo. Per migrare, aggiorna insieme le dipendenze, verifica le firme e ripeti le prove di apertura, annullamento e salvataggio. Le copie di COMPONENTS servono a riprodurre test storici. Restano disponibili le altre versioni usate da esempi e programmi precedenti.
