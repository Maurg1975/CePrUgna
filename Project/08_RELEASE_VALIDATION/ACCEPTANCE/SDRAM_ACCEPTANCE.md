# Accettazione e promozione — 6 novembre 2026

Maurizio ha confermato la versione `CePrUgna_SDRAM_Physical_Memory_v0.1.0_RC1.zip` con:

> funziona, procedi

La candidata viene promossa a **v0.1.0 STABLE**. L'accettazione è riferita
al funzionamento sul Tang; la risposta non dettaglia test QUICK/FULL, UART/TCP,
occupazione FPGA o margini di timing. Non vengono aggiunti risultati presunti.
Nessuna nuova prova fisica è stata eseguita da chi confeziona questa release.

Il confronto con lo ZIP RC1 (SHA256 `7cf1c9d7d5d78615f0b0425bbcf3fcf7ad575a1ba758fc36a0e2ca8d40a7f009`) conferma identità di tutti
i sorgenti RTL, firmware, vincoli, progetto, diagnostico, OS e prove funzionali.
Il progetto è rinominato STABLE senza cambiarne i byte. Il diagnostico mantiene
nome e banner RC1. Documentazione e verificatore sono aggiornati alla promozione.

`PROMOTION.json` elenca le corrispondenze file per file; `RESULTS.md` e i log
sono le evidenze originali antecedenti all'accettazione e rimangono invariati.
Le suite 2.1.0 incorporano lo stesso componente senza nuove modifiche funzionali.
