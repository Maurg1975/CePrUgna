# DEV 0.8.0 e BUILD 0.4.0 · Unified 3.5.0 STABLE

Apri [CePrUgna](../../CePrUgna.html) e scegli **Development**. Vedi [collaudo](../COLLAUDO350.md) e [libreria BUILD](../09_LIBRARIES/BUILD_v0.4.0/README.md).

## Flusso di lavoro

Con **N** crea un sorgente autonomo. **C** seleziona i sorgenti CePr e i lavori importati, **S** i testi e gli assembly, **E** modifica la selezione tramite EDITOR. Dopo un salvataggio, B usa l'ID della versione restituita dall'editor. Per file grandi che superano la capacità dell'editor usa direttamente l'importazione e B. **D** visualizza l'ultima diagnostica di errore. **L** richiede il caricamento dell'ultimo prodotto eseguibile CPM5 o CPM6. Per eseguire un comando attendi sempre la conferma della Shell.

La compilazione avviene nel client locale. Il modulo sulla CPU passa a BUILD soltanto gli ID e le opzioni. Per i sorgenti autonomi basta **B**. Per un progetto con più file importa insieme il sorgente, il progetto e le eventuali librerie esterne. DEV mantiene le opzioni quando cambi sorgente durante la stessa sessione. **P, X, Esc** ripristina le impostazioni iniziali. Rientrando con DEV RUN si parte dalle opzioni iniziali.

### Menu P

| Comando | Effetto |
|---|---|
| P / R | Associa un testo .project o .sdk-project per ID oppure rimuove l'associazione |
| A / U | Aggiunge un pacchetto .cpl.json per ID oppure stacca l'ultimo. U lascia intatta la risorsa |
| T | Attiva o disattiva il catalogo integrato. Disattivalo per riprodurre un insieme chiuso di librerie |
| M | Cambia modalità nell'ordine riportato qui sotto |
| O | Passa tra Auto, ASM, SDK, Paste e Symbols |
| X | Azzera le opzioni senza cancellare i file |
| Q o Esc | Torna a DEV |

### Modalità

1. **CePr** usa lo stesso percorso di compilazione della CLI. Accetta dichiarazioni nel sorgente, progetto separato oppure entrambi se coerenti. FORMAT assente produce normalmente CPM5. Una dichiarazione LIBRARY produce un pacchetto CPL. Un file .cepr-workspace.json versione 1 utilizza esattamente il progetto e le librerie contenuti al suo interno. Prima di aprirlo scollega le associazioni esterne.
2. **SDK** riceve il progetto SDK e l'assembly locale. Con COMMAND crea un modulo, altrimenti un pacchetto. Il .asm di un modulo già collegato contiene anche gli involucri SDK e si riassembla in modalità ASM.
3. **ASM** assembla direttamente con l'SDK. Il risultato è un'immagine binaria generica.
4. **OS** usa l'assemblatore di riferimento adattato a JavaScript con base 0x10000 e segmento 0xF000.
5. **ROM** usa base zero e segmento 0xF000 per il serial loader.
6. **Suite** applica i passaggi speciali di EDITOR, FILES e MUSICDEMO Christmas della 3.3.0. EDITOR riceve OPEN opzionale, FILES il collegamento APP2 e MUSICDEMO le tre tabelle musicali predefinite. Per questi tre risultati usa i sorgenti e i progetti corrispondenti della Unified. I passaggi richiedono le strutture assembly attese. Per gli altri programmi scegli CePr.

**Auto** salva il prodotto principale in FILE. Gli altri prodotti disponibili si scaricano dal pannello DEV, fino alla compilazione successiva o alla chiusura della sessione. Scegli O prima di B per pubblicare un prodotto diverso come risorsa. Paste è disponibile per CPM5. Symbols è disponibile per le immagini assemblate. Immagini grezze, librerie e testi sono esclusi da L. DEV non installa il firmware e non programma la FPGA.

### Dipendenze e provenienza

Sono inclusi i 35 pacchetti della raccolta 09_LIBRARIES, 24 pacchetti aggiuntivi dei giochi e BUILD 0.4.0. L'SDK dispone anche di MATHX e TEXT 1.1.0. Le direttive USE restano sotto il controllo del compilatore e del linker. Una libreria personale sostituisce nel catalogo tutte le versioni dello stesso nome per quella compilazione. Allega le versioni desiderate oppure usa un workspace. Due pacchetti espliciti con lo stesso nome e la stessa versione vengono rifiutati. Per le versioni esatte indica tutti e tre i numeri nella USE.

Ogni build riuscita salva un nuovo ID e una relazione built_from verso il sorgente, il progetto e ciascun pacchetto esplicito, in una singola transazione. Un workspace è un'unica risorsa. I pacchetti incorporati appartengono alla versione del catalogo. Il nome di un file non risolve le dipendenze. Con un progetto incompleto consulta D, correggi l'input e ripeti B.

## Limiti della versione

- Fino a 60 ID di libreria per richiesta. Un file .cpl.json può anche contenere un elenco di pacchetti. Il tipo per A è application/x-cepr-cpl, assegnato dall'importatore DEV e dalla compilazione di una libreria.
- File di ingresso UTF-8 senza NUL, fino a 32 MiB ciascuno. Immagini fino a 8 MiB e ulteriori vincoli del formato e della memoria di destinazione. Una build riuscita non garantisce spazio sufficiente per LOAD.
- Il compilatore usa la memoria del browser. Un programma grande può impegnare l'interfaccia durante la compilazione. La diagnostica LINK conserva fino a 160 byte.
- L'obiettivo è la toolchain CePr e R4A32 della 3.3.0. La modalità Suite riproduce le tre personalizzazioni indicate. Restano esterni la sintesi Verilog, i generatori di dati, gli script arbitrari e le vecchie versioni dei compilatori. Le modalità OS e ROM sono state confrontate sui due sorgenti della suite. Non è dimostrata l'equivalenza con ogni espressione Python dell'assemblatore di riferimento.

