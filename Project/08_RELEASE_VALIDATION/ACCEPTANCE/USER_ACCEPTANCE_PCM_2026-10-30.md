# Accettazione PCM — 30 ottobre 2026

L'utente, dopo aver ricevuto Development Suite 1.15.0 RC3 con client
0.6.3 RC1 PCMSTREAM, ha confermato: «funziona, sia con uart che ethernet».
La conferma segue la prova richiesta per il gracidio residuo della RC2.
Si registra quindi il collaudo PCM riuscito sui due trasporti, riferito dall'utente.

Non sono stati allegati nuovi log o una registrazione audio. Non si attribuiscono
alla conferma valori numerici di underrun, prove di durata, né esiti separati
per Esc, cambi sessione o ogni caso della matrice software. La causa fisica
esatta del precedente gracidio non è misurata da questo riscontro.

Development 1.15.0 STABLE e Browser Client 0.6.3 STABLE consolidano la RC3:
il motore PCM, i ricevitori, i codec e le funzioni di trasporto sono identici.
Nel client cambiano soltanto le etichette di versione; sorgenti CePr, librerie,
30 build, PCMDEMO 0.1.1, editor eseguibile, OS e firmware sono invariati.
La Complete Suite 1.9.2 STABLE resta la base OS/firmware esterna.

Le prove automatiche funzionali rimangono quelle RC3 e non sono presentate
come nuove esecuzioni: 260 chiamate di sonda, 45 gruppi ISA/ricevitore,
40 tracce, 8 gruppi host, 6 rendering numerico, 5 timing e regressioni client.
In questa promozione si controllano identità, nuove etichette via HTTP e log,
percorsi, checksum e archivi. Non è stato eseguito un nuovo collaudo hardware
indipendente. I limiti dichiarati dei test simulati restano validi.
