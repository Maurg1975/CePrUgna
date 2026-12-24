# CePrUgna A1FAR — Fase 2 A1 Bridge RC1

Prova di chiamata lontana a due argomenti U32, generata da sorgente CePr.
Il modulo supera 64 KiB e il target e oltre +/-32 KiB dal chiamante.

## Sul Tang Nano 20K

Usare il firmware SDRAM STABLE, OS Shell 0.14.0 STABLE e Browser Client 0.7.0 STABLE.
Dalla LINK SHELL: LOAD MODULE FILE -> `A1FAR.bin`; dopo `LOADED A1FAR` digitare
`A1FAR RUN`, quindi `UNLOAD A1FAR`.

Output atteso: `A1 FAR CALL OK`.

Il programma verifica entrambi i parametri U32: `0x12345678` e `0x89ABCDEF`.
Una stampa `A1 FAR CALL FAIL` indica un errore; non promuovere la RC.
Dimensione: 93984 byte; comando diagnostico: `LOAD 93984 0x4268`.

## Principio

Solo quando A1 e vivo in un CALL lontano, il compilatore salva A1 su stack e
salta a un bridge vicino alla funzione, che ripristina A1 e lo stack prima
dell'ingresso effettivo. A0, A2 e i registri dati non vengono modificati dal bridge.
La ISA 3.0, la CPU, l'OS e il controller SDRAM restano invariati.

La stessa immagine funziona in tre basi SDRAM nell'OS assembly emulato.
Un test fisico del nuovo modulo deve essere confermato dall'utente.
