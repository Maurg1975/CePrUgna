# Language 0.17.1 LIBRARIES RC1

La fusione di più STORE consecutivi allo stesso indirizzo base utilizzava
sempre un registro a 16 bit. Il controllo escludeva gli array di altri tipi,
ma non verificava il tipo del valore nel percorso di memoria grezza.

Effetti riprodotti: DSCORE e GRAPHALG non si ricompilavano con valori U32;
gli STORE raw di BYTE potevano scrivere anche il byte adiacente. Anche gli S16
venivano inviati al caricamento U16 e rifiutati.

La correzione limita questa ottimizzazione ai valori raw U16. BYTE, S16 e U32
seguono il percorso ordinario, già sensibile al tipo, senza modificare la
semantica del linguaggio o i sorgenti delle librerie. Gli array conservano
il controllo precedente. Il riferimento storico era `10_PROVENANCE/LANGUAGE_0.17.1.patch`; il file non è incluso nella distribuzione Unified.

STORETST controlla valore e byte adiacente per BYTE e due scritture consecutive
per S16, U32 e U16, eseguendo il binario sull'OS nel modello ISA. I 36 sorgenti
di libreria tornano compilabili; i 37 moduli con librerie ricompilate sono
identici alle compilazioni con i CPL originali. I 22 binari storici disponibili
e i nove LAB della Complete mantengono gli stessi hash.

Questo è il solo cambiamento semantico del core. I commenti storici generati
dal compilatore sono preservati come provenienza; il nome del file identifica
la revisione corrente. Il core 0.17.0 di confronto è mantenuto in 08_RELEASE_VALIDATION/fixtures/legacy_compilers/; gli altri snapshot storici non sono inclusi.
