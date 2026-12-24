# Piano di collaudo fisico EVENTS RC1

Stato aggiornato al 21 ottobre 2026: prova funzionale su Tang/TCP da LINKTERM
positiva secondo il riscontro dell'utente. Il verbale hardware (verbale storico del 20 ottobre 2026, non incluso)
specifica quali passaggi sono presenti nel log. Le voci seguenti restano il
piano completo di riferimento, non un elenco di tutti i casi dichiarati PASS.
Il nuovo riscontro non documenta una ripetizione fisica su UART.

Ripetere su UART 115200 e su TCP/W5500 con il runtime corrente. Questa RC non
modifica bitstream o firmware del trasporto. Il browser va riavviato con i nuovi
file e l'OS va selezionato esplicitamente nel file picker.

1. Boot OS 0.13.0, ABOUT, LINKTERM, caricare i sei PASTE EVENTS. Eseguire un ECHO
   prima e dopo ciascun LAB. Nessun CLOSE/RAW deve comparire durante il ritorno normale.
2. AUDIOLAB: tono PCM circa 2 s, 68 blocchi da 240 byte, crediti senza blocco.
   Ripetere e interrompere con Esc; verificare assenza di audio residuo.
3. SOUNDLAB: quattro toni, timbri diversi, fine naturale e prompt. Ripetere.
4. SYNTHLAB: accordo, bend, release, rumore, silenzio e prompt. Provare Esc nel
   mezzo dell'accordo; nessuna voce/timer deve restare attivo.
5. POINTERLAB: muovere il puntatore, pulsante primario, Shift+movimento relativo,
   rotella; feedback VECTOR a scene complete. Esc deve fermare la produzione
   senza chiudere LINK. ECHO successivo e nessun evento pointer in coda dopo RET.
6. GAMEPADLAB: collegare un gamepad, premere un pulsante per renderlo visibile
   al browser, muovere assi/pulsanti, scollegarlo (neutral), Esc. Provare anche
   senza dispositivo, cambio scheda/finestra e rientro.
7. DATALAB: COMPLETE 1024 byte, scaricare e verificare 00..FF ripetuto 4 volte;
   ripetere nella stessa sessione. Ripetere LOAD di un modulo dopo il trasferimento.
8. VECTORLAB, RASTERLAB, TERMLAB e un gioco CONSOLE: output indipendenti e prompt
   mantenuto. Il cambio View non apre/chiude LINK.
9. CLOSE durante AWAIT: ACK, RAW, input/audio disattivati. Riaprire LINKTERM.
   BREAK/S2: recuperare il target e riallineare il client tramite riconnessione.
10. STREAMTEST RUN: dopo CLOSE/ACK e SUSPEND, nella console RAW scrivere
    abc e premere SEND una volta (61 62 63 0D). Attendere RESUME/CAPS e il
    prompt LINKTERM. Senza i quattro byte il diagnostico resta in attesa.

Annotare versione browser/OS, trasporto, eventuali FRAME REJECT/overrun e sintomo.
I test software usano FIFO illimitate e trasmissione istantanea: non dimostrano
il margine temporale hardware, la qualità acustica o la compatibilità di un
controller fisico. Non promuovere a STABLE senza queste verifiche.
