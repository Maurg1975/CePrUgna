# CEPRBIG — primo modulo CPM6 compilato da CePr

Apri `CEPRBIG.project` e `CEPRBIG.cepr` nell'editor della **Development 2.2.3 RC1** e premi Compila. Scarica `CEPRBIG.bin`, o usa il binario già incluso. Dimensione **150.164 byte**.

Con Tang Nano 20K e firmware SDRAM della Complete Suite 2.2.0 STABLE:

1. BOOT OS con OS Shell **v0.14.0 STABLE**.
2. LINK SHELL nel Browser Client **v0.7.0 STABLE**.
3. `LOAD MODULE FILE (.bin/.txt)` scegliendo `CEPRBIG.bin`.
4. Dopo `LOADED CEPRBIG`, digita **`CEPRBIG RUN`**: atteso `CEPR CPM6 150KB OK`.
5. `UNLOAD CEPRBIG`.

Questa è una RC non ancora verificata sul Tang. Per ripristinare l'ambiente precedente, usa le suite STABLE 2.2.0. Il programma scrive inoltre il byte 77 nell'ultimo array (oltre 120 KiB dalla base), per esercitare il riferimento lontano PIC.
