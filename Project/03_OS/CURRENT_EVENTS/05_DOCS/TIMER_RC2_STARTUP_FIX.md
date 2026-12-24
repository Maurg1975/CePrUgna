# RC2 — blocco iniziale dopo Invio

Il test fisico della RC1 ha mostrato `TICK 1 SEQ 279 SKIPPED 278` dopo una
pausa iniziale. Con periodo 133 ms, la sequenza implica circa 37,1 secondi
trascorsi prima della prima consegna periodica. Il normale primo tick deve
arrivare circa 133 ms dopo ARM, e il one-shot circa 2 secondi dopo la propria ARM.

## Causa riprodotta

La Shell conserva la proprietà del rilascio dell'Invio che ha avviato il
programma. `link_receive_frame` scarta correttamente quel KEY_UP. Nella RC1,
però, continuava a cercare un nuovo frame dentro la lettura bloccante. Se
il browser non inviava altro, EVENT AWAIT non tornava più allo scheduler
TIMER, anche se i timer erano scaduti.

La riproduzione sulla RC1 reale assemblata, con due timer attivi e il solo
KEY_UP di Invio seguito da silenzio, resta bloccata dopo 40,2678 secondi di
clock simulato. Il codice Invio è stato consumato e i timer restano attivi:
non è un ritardo di ARM né un errore nel calcolo della sequenza.
I test iniziali non includevano questa combinazione di rilascio e silenzio.

## Correzione

L'OS aggiunge un ingresso cooperativo al ricevitore LINK, usato da EVENT AWAIT
e da RECEIVE del TIMER nativo. Restituisce il controllo allo scheduler quando
scarta un frame o non trova byte da leggere. I consumatori che richiedono la
lettura bloccante continuano a usare l'ingresso precedente.

- Il filtro dell'Invio resta attivo; KEY_UP non viene inoltrato artificialmente
  al programma.
- Anche ALL_KEYS_UP, rumore, header non validi e checksum errati cedono il
  controllo, evitando che un pacchetto da scartare blocchi i timer.
- I metadati RX vengono azzerati quando non esiste un frame pubblicabile:
  un successivo AWAIT non può esporre una TEXT scartata come se fosse valida.
- Un frame già iniziato rimane atomico. La RC2 non introduce parsing
  incrementale o timeout per un vero frame troncato.
- Nessuna modifica a librerie, programmi LAB, client, firmware o bitstream.

L'ingresso è interno all'OS: il suo risultato 6 significa «nessun frame
pubblicabile» e non viene propagato al programma come errore di AWAIT.
ABI pubblica 0.11 e protocollo TIMER restano identici alla RC1.

## Prove

`04_TESTS/test_timer_receive_yield.py` esegue le vere istruzioni CPU e copre:
KEY_UP/ALL_KEYS_UP seguiti da silenzio, UART/TCP, AWAIT/RECEIVE, rilascio
frammentato, dati corrotti, pulizia RX e terminazione dei binari TIMEROSLAB
e TIMERLAB originali dopo un comando completo con rilascio di Invio.
Il primo tick è sequenza 1, nessuna scadenza saltata; il one-shot arriva dopo
i primi tick. Sono rieseguite le regressioni timer, endpoint, input, stack,
riapertura LINK e giochi. Queste sono prove nel modello ISA.
La successiva accettazione fisica di TIMEROSLAB è registrata in
`../STABLE_PROMOTION_2026-11-07.md`; il binario STABLE è identico alla RC2.

## Prova sul Tang

BOOT `CePrUgna_OS_Shell_v0.15.0_STABLE.bin`. Verificare il banner RC2,
entrare in LINK SHELL, caricare il TIMEROSLAB già usato ed eseguire
`TIMEROSLAB RUN`, rilasciando normalmente Invio e senza altri input.
Attesi `TICK 1 SEQ 1 SKIPPED 0`, one-shot dopo circa 2 s e 22 tick totali.
Ripetere il comando, provare ESC e poi UART/Ethernet.
La scritta `TIMEROSLAB RC1` è prevista: il programma è byte-identico e la
correzione è esclusivamente nell'OS, che deve invece mostrare RC2.
