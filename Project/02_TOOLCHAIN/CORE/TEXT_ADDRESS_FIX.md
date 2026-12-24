# Language 0.17.2 TEXT RC1

`loadTextAddress` usava `loadString`, che per uno STR/U32 scalare in A1
impiegava A0 come temporaneo. In TEXTCOPY A0 conteneva già la destinazione;
in COMPARE conteneva il primo operando. La copia poteva scrivere nello storage
del puntatore sorgente invece che nel buffer, corrompendo dati o stack.

La dereferenziazione usa ora il registro richiesto: `addrOfStorage(v, areg)`
seguito da `MOV areg,[areg]`. Il registro dell'altro operando resta intatto.
Literal, costanti e array conservano il percorso precedente. Nessun cambiamento
di sintassi, ABI o della correzione STORE. Il diff completo minimo e gli hash
sono in `90_DOCUMENTATION/HISTORY/BUILD_LEGACY/LANGUAGE_0.17.2.json` e `LANGUAGE_0.17.2.patch` dalla radice.

TEXTADDR controlla globale/locale/parametri STR/U32, copia, confronto,
troncamento e guardia stack; LENGTH/PARSE restano corretti. Lo stesso sorgente
con 0.17.1 fallisce GLOBAL DATA, con 0.17.2 passa due RUN ed ECHO su entrambi
i trasporti simulati. TERMINAL prova anche una stringa da 256 byte rifiutata
senza danni. Sorgenti/verificatore in `08_RELEASE_VALIDATION/terminal_checks`.
