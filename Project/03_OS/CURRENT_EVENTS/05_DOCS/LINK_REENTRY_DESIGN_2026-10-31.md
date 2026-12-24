# Design note: LINKTERM reentry / persistent TERMINAL — OS 0.13.2 STABLE

## Causa

OS 0.13.1 `cmd_linkterm` richiama `link_terminal_begin`, che dopo CAPABILITIES
emetteva TERMINAL/SET_CURSOR(0,0) e poi, tramite `puts(msg_banner)`, scriveva
il banner. Il ricevitore OEC (`oec_receiver.js`) conserva invece giustamente
`TerminalModel` su CLOSE e `openSession()`. Il risultato era una sovrascrittura
parziale della vecchia schermata, senza cancellazione: i nuovi caratteri si
mescolavano con quelli precedenti.

## Modifica strutturale

Nel solo `link_terminal_begin` dell'OS, sostituire la posizione forzata
(SET_CURSOR 0,0 + tracking colonna) con `print_crlf` dopo la negoziazione.
Il newline è instradato come TERMINAL/WRITE_UTF8(LF) e viene eseguito rispetto
alla posizione **reale del TerminalModel** presso il ricevitore. Non bisogna
inferire la posizione dal browser, né sincronizzare manualmente il cursore.
Il nome print_crlf è storico: il suo comportamento attuale è un solo LF.

Il banner già presente in `msg_banner` viene poi emesso sulla riga seguente.
Il terminale non viene azzerato; `TERMCLEAR` rimane l'operazione esplicita.
Al primo ingresso su terminale nuovo, la prima riga resta vuota: decisione
intenzionale per garantire un comportamento omogeneo senza introdurre una nuova
query/proprietà del cursore nel protocollo. Se un'applicazione lascia il cursore
in un punto non finale, il comportamento segue quella posizione corrente,
come prevedono le semantiche dei terminali; non è un archivio immutabile.

`link_resume_shell` per moduli STREAM già usava `print_crlf` senza HOME.
Non vengono modificati OEC, LINK, client, firmware, ABI, TERMLAB o TERMDEMO.
Nessun workaround basato sul testo del banner.

## Capienza

0.13.1 STABLE: 23459 byte; 0.13.2 RC1: 23437 byte (-22 byte).
Riserva più ampia per il set legacy da quattro moduli, e nessun cambiamento
dell'indirizzo di ingresso o delle API.

## Test

`04_TESTS/test_link_reentry.py` esegue il codice OS nell'emulatore ISA3 su
modelli UART/TCP, attraversando `LINKTERM -> CLOSE/CLOSE_ACK -> LINKTERM`,
con ritrasmissione dei frame al `TerminalModel` JavaScript reale della suite.
Verifica l'assenza di SET_CURSOR e CLEAR_SCREEN nelle aperture, il mantenimento
dei caratteri della sessione precedente, due banner distinti e nessun errore
semantico. Passano anche ownership/TERMDEMO e ABI legacy.
Il test completo `validate_flows.py` non è concluso: timeout dopo 8 PASS.
Il 31/10/2026 l’utente ha confermato che la RC1 funziona sul Tang fisico; il binario STABLE resta byte-identico alla RC1. Non equivale al collaudo completo delle due suite.
