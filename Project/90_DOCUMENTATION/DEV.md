# DEV 0.11.0 e BUILD 0.4.0 · Unified 3.7.0 STABLE

Apri [CePrUgna](../../CePrUgna.html) e scegli **Development**. Vedi [collaudo di DEV](../08_APPLICATIONS/DEV/RELEASE_STATUS.md) e [libreria BUILD](../09_LIBRARIES/BUILD_v0.4.0/README.md).

## Flusso di lavoro

Nel menu tocca una volta il pulsante del comando. Da tastiera scegli la voce con le frecce o con la lettera indicata e premi Invio. Negli elenchi controlla l’ID e conferma con Invio. Esc annulla la scelta.

- **N** crea un sorgente CePr. Al primo **F2** compaiono nell’ordine descrizione e soggetti facoltativi, poi il nome obbligatorio. Conferma con F2. Le revisioni successive si salvano direttamente con F2.
- **All sources** o **Tab** apre insieme sorgenti CePr, workspace, testi e assembly. Sul terminale ridotto usa **O** nel menu principale. **C** filtra i sorgenti CePr e i workspace, **S** i testi semplici e gli assembly. La selezione dipende dal tipo della risorsa.
- **E** modifica la selezione tramite EDITOR. **B** compila l’ID selezionato. Se manca il sorgente, entrambi aprono l’elenco completo e proseguono dopo la conferma. Dalla Shell, **DEV EDIT** e **DEV BUILD** aprono lo stesso elenco. DEV BUILD usa le opzioni iniziali.
- Dopo il salvataggio DEV segue l’ID restituito dall’editor. Se l’apertura fallisce la selezione rimane disponibile. Per i file troppo grandi per l’editor usa l’importazione e B.

### Compilazione e caricamento

- **B** mostra il nome del prodotto, il formato, l’ID generato e l’ID del sorgente. In caso di errore il messaggio compare subito. **D** richiama il risultato dell’ultimo tentativo, anche se hai cambiato selezione.
- **L** carica direttamente il modulo indicato da `L Load #` se la revisione selezionata coincide con quella compilata e le opzioni sono rimaste invariate. Dopo una modifica alle opzioni, anche se ripristini i valori precedenti, L apre l’elenco. Lo stesso vale se manca una build eseguibile, se B ha dato errore o se hai riaperto DEV. Se la build indicata è stata eliminata, ha un tipo errato o risulta danneggiata, L segnala il problema. Premi di nuovo L per scegliere un altro modulo. D conserva i dati della compilazione.
- **A** nel menu principale apre sempre i moduli salvati CPM5 e CPM6. Usa le frecce, controlla il nome e l’ID, poi premi Invio per caricare. Su due build omonime l’ID distingue le versioni. Il client indica anche l’ID sorgente quando disponibile. **I** apre i dettagli. **Esc** annulla e conserva la selezione del sorgente e le opzioni. Nel menu **P**, la lettera **A** continua ad aggiungere una libreria.
- Il caricamento restituisce il controllo alla Shell. Attendi **LOADED**, i comandi e il prompt prima di eseguire il programma. Per esempio, dopo aver caricato SALUTO, digita `SALUTO RUN`. Puoi ripetere il comando finché il modulo è residente. Per un comando RUN senza argomenti il client propone anche **Run**. Negli altri casi consulta le firme mostrate e invia il comando alla Shell.
- Dopo il riavvio, apri **Development → A** nello stesso archivio persistente. La scelta non genera nuove build. Con **Memory only** esporta il backup prima di chiudere. Se DEV è già residente, il comando Shell `DEV LOAD` segue la stessa regola di L.

La compilazione avviene nel client locale. Il modulo sulla CPU passa a BUILD soltanto gli ID e le opzioni. Per i sorgenti autonomi basta **B**. Per un progetto con più file importa insieme il sorgente, il progetto e le eventuali librerie esterne. DEV mantiene le opzioni quando cambi sorgente durante la stessa sessione. **P, X, Esc** ripristina le impostazioni iniziali. Rientrando con DEV RUN si parte dalle opzioni iniziali.

### Riprendere il lavoro

Quando esci da DEV o carichi un modulo, DEV conserva in memoria l’ultima selezione e le opzioni. Riapri **Development** o invia `DEV RUN`. Prima di scegliere un altro sorgente o impostare le opzioni, premi **F4** o tocca **Resume**. Sul terminale ridotto usa **R**. Il riepilogo indica ID del sorgente, ID del progetto e numero di librerie. Zero indica una selezione assente.

DEV verifica l’esistenza e il tipo di ogni risorsa prima di ripristinare insieme sorgente, progetto, librerie nell’ordine originale, modalità, catalogo e prodotto. Se una risorsa manca o il tipo è incompatibile, la ripresa si ferma e il menu resta alle impostazioni iniziali. Una nuova revisione o un omonimo non sostituisce mai l’ID salvato. Dopo la ripresa **B** compila e **A** o **L** apre i moduli salvati.

La sola consultazione dell’archivio a menu vuoto conserva la possibilità di ripresa. **P → X** azzera le opzioni e scarta quelle memorizzate. Il sorgente attualmente selezionato resta disponibile. La ripresa dura finché DEV è residente nella stessa VM. Chiudendo la sessione o scaricando DEV, perdi questa memoria. I file e le build restano nell’archivio persistente.

### Quando il nome è già in memoria

Con `ERR NAME EXISTS` la Shell ha rifiutato il nuovo caricamento. Il nome da solo non identifica una build.

- **Use resident** mantiene il modulo in memoria. Il client interroga la Shell con `HELP` e mostra i comandi effettivi del modulo residente. Se è disponibile RUN senza argomenti puoi avviarlo con **Run**.
- **Replace with #ID** chiede conferma. Controlla l’ID. Il client verifica che i byte nell’archivio coincidano con quelli appena richiesti, invia `UNLOAD nome` e attende `UNLOADED nome` e il nuovo prompt prima di ripetere LOAD. Annullando la conferma il modulo rimane attivo. Dopo UNLOAD lo stato in memoria è perso, anche se il secondo caricamento fallisce.

Puoi anche digitare `UNLOAD SALUTO` e scegliere la build da **Development → A**. Nessuna opzione esegue o ricompila automaticamente il programma.

### Menu P

| Comando | Effetto |
|---|---|
| P | Cerca tra i testi con `.project` nel nome, oppure `.sdk-project` in modalità SDK. Mostra nome e ID del progetto scelto |
| F / R | F estende la scelta a tutti i testi semplici. R scollega il progetto |
| A / U | Aggiunge un pacchetto .cpl.json per ID oppure stacca l'ultimo. U lascia intatta la risorsa |
| Tab | Mostra le librerie associate per nome e ID. Sul terminale ridotto usa L |
| T | Attiva o disattiva il catalogo integrato. Disattivalo per riprodurre un insieme chiuso di librerie |
| M | Scegli direttamente una delle sei modalità numerate qui sotto |
| O | Scegli il prodotto da salvare in archivio tra quelli previsti dalla modalità |
| X | Azzera le opzioni senza cancellare i file |
| Q o Esc | Torna a DEV |

In **P → Tab** vedi sei librerie per pagina. Usa **N** per la pagina successiva e **P** per la precedente. Per scollegare una risorsa scegli la riga con il numero o le frecce e premi Invio, oppure tocca **Unlink #ID**. Le altre librerie conservano l’ordine. **Q** o **Esc** annulla. I file restano nell’archivio. Se un file contiene più pacchetti, l’associazione riguarda l’intero file.

In **M** e **O** tocca un’opzione oppure digita il numero e premi Invio. **Q** o **Esc** torna a **P** senza modifiche. Un cambio di modalità conserva il prodotto se compatibile, altrimenti lo riporta ad **Auto** con un avviso. Il progetto e le librerie restano associati.

### Modalità

1. **CePr** usa lo stesso percorso di compilazione della CLI. Accetta dichiarazioni nel sorgente, progetto separato oppure entrambi se coerenti. FORMAT assente produce normalmente CPM5. Una dichiarazione LIBRARY produce un pacchetto CPL. Un file .cepr-workspace.json versione 1 utilizza esattamente il progetto e le librerie contenuti al suo interno. Prima di aprirlo scollega le associazioni esterne.
2. **SDK** riceve il progetto SDK e l'assembly locale. Con COMMAND crea un modulo, altrimenti un pacchetto. Il .asm di un modulo già collegato contiene anche gli involucri SDK e si riassembla in modalità ASM.
3. **ASM** assembla direttamente con l'SDK. Il risultato è un'immagine binaria generica.
4. **OS** usa l'assemblatore di riferimento adattato a JavaScript con base 0x10000 e segmento 0xF000.
5. **ROM** usa base zero e segmento 0xF000 per il serial loader.
6. **Suite** aggiunge OPEN opzionale a EDITOR e le tre tabelle predefinite a MUSICDEMO Christmas. Per FILES 0.9.0 mantiene il collegamento APP2. FILES 0.10.0 incorpora la libreria EDITOR e produce lo stesso modulo in modalità **CePr** e **Suite**. Per questi tre risultati usa i sorgenti e i progetti corrispondenti della Unified. I passaggi richiedono le strutture assembly attese. Per gli altri programmi scegli CePr.

### Prodotto da salvare in archivio

| Modalità | Scelte di O |
|---|---|
| CePr, SDK | 1 Auto · 2 ASM · 3 SDK · 4 Paste |
| ASM, OS, ROM | 1 Auto · 5 Symbols |
| Suite | 1 Auto · 2 ASM · 3 SDK |

**Auto** salva il prodotto principale in FILE. Gli altri prodotti disponibili si scaricano dal pannello DEV, fino alla compilazione successiva o alla chiusura della sessione. Scegli O prima di B per pubblicare un prodotto diverso come risorsa. La disponibilità finale dipende dal sorgente. Paste richiede CPM5. Se la build non genera il prodotto richiesto, scegli **P → O → 1** e ripeti B. Symbols è disponibile per le immagini assemblate. Immagini grezze, librerie e testi sono esclusi da L. DEV non installa il firmware e non programma la FPGA.

### Dipendenze e provenienza

Sono inclusi i 35 pacchetti della raccolta 09_LIBRARIES, 24 pacchetti aggiuntivi dei giochi e BUILD 0.4.0. L'SDK dispone anche di MATHX e TEXT 1.1.0. Le direttive USE restano sotto il controllo del compilatore e del linker. Una libreria personale sostituisce nel catalogo tutte le versioni dello stesso nome per quella compilazione. Allega le versioni desiderate oppure usa un workspace. Due pacchetti espliciti con lo stesso nome e la stessa versione vengono rifiutati. Per le versioni esatte indica tutti e tre i numeri nella USE.

Ogni build riuscita salva un nuovo ID e una relazione built_from verso il sorgente, il progetto e ciascun pacchetto esplicito, in una singola transazione. Un workspace è un'unica risorsa. I pacchetti incorporati appartengono alla versione del catalogo. Il nome di un file non risolve le dipendenze. Con un progetto incompleto consulta D, correggi l'input e ripeti B.

## Limiti della versione

- Fino a 60 ID di libreria per richiesta. Un file .cpl.json può anche contenere un elenco di pacchetti. Il tipo per P → A è application/x-cepr-cpl, assegnato dall'importatore DEV e dalla compilazione di una libreria.
- File di ingresso UTF-8 senza NUL, fino a 32 MiB ciascuno. Immagini fino a 8 MiB e ulteriori vincoli del formato e della memoria di destinazione. Una build riuscita non garantisce spazio sufficiente per LOAD.
- Il compilatore usa la memoria del browser. Un programma grande può impegnare l'interfaccia durante la compilazione. La diagnostica LINK conserva fino a 160 byte.
- L'obiettivo è la toolchain CePr e R4A32 della 3.3.0. La modalità Suite riproduce le tre personalizzazioni indicate. Restano esterni la sintesi Verilog, i generatori di dati, gli script arbitrari e le vecchie versioni dei compilatori. Le modalità OS e ROM sono state confrontate sui due sorgenti della suite. Non è dimostrata l'equivalenza con ogni espressione Python dell'assemblatore di riferimento.

