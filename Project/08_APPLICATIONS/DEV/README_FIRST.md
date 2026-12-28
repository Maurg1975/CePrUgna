# DEV 0.11.0 · Unified 3.6.0 + EDITOR 0.10.0 RC1

Con **A** carichi un modulo salvato. Con **B** compili il sorgente e con **L** carichi la build corrente. Vedi la [guida DEV](../../90_DOCUMENTATION/DEV.md).

Tocca una volta un comando oppure digita la lettera e premi Invio. **Tab** apre tutti i sorgenti. In **P** scegli **M** per la modalità o **O** per il prodotto da salvare. Vedi [comandi](./DEV_LOAD_INSTRUCTIONS.txt), [progetto](./DEV.project) e [interfacce](../../90_DOCUMENTATION/UI.md).

Con **P → Tab** scegli la libreria da scollegare. Alla successiva apertura di DEV nella stessa sessione usa **F4** per riprendere sorgente e associazioni. Se il modulo è già residente, il client propone di usarlo oppure sostituirlo con l’ID selezionato.

Dalla cartella Project esegui `python REBUILD_CRM.py DEV` con Node.js disponibile. La ricompilazione avviene in una cartella temporanea e confronta i binari senza sovrascriverli.
