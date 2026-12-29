# FILES 0.10.0 · CePrUgna Virtual

Il 29 dicembre 2026 Maurizio ha verificato nel browser FILES 0.10.0 RC1 (`852ce33`) e la suite 3.8.0 RC1 (`2476484`) e ha approvato la promozione a STABLE.

La [Unified 3.8.0 STABLE](../../COLLAUDO380.md) conserva il binario di FILES che ha superato entrambe le prove. Rispetto alla [3.7.0 STABLE](../../COLLAUDO370.md), FILES è l’unico dei 35 moduli con un binario diverso. DEV 0.11.0, EDITOR 0.10.0 autonomo, OS e firmware restano invariati.

## Modifica dalla scheda

**E** apre il documento per ID tramite la libreria EDITOR 0.10.0. All’uscita FILES legge l’ID restituito dall’editor e riapre la scheda nella stessa esecuzione. Non occorre caricare EDITOR, riavviare FILES tramite APP2 o cercare le revisioni nell’archivio.

| Operazione | Scheda al ritorno |
|---|---|
| F2 con modifiche | Nuova revisione |
| F3 confermato, anche con lo stesso nome | Nuova copia indipendente |
| F3 annullato, uscita senza modifiche o scarto delle ultime modifiche | Ultimo ID salvato nella sessione oppure ID di partenza |
| Errore in apertura o salvataggio | Avviso con l’ID conservato. Un salvataggio riuscito prima dell’errore resta valido |

L’elenco usa RESOURCESELECT 0.14.0. Quando cambia l’ID, FILES aggiorna l’elenco e cerca la nuova riga rispettando filtro e ordine. Se la copia non rientra nel filtro, si può riaprire per ID. Una sessione senza modifiche riprende la pagina sospesa.

## Dimensioni e compilazione

- `FILES.bin` occupa 246.657 byte. SHA-256 `47f41bbba5991c3ec32ba5072fd9c6a336d41ae222722935274690eba4556dbb`.
- A partire da una sessione vuota si caricano 135.249 byte in meno rispetto ai 381.906 byte di FILES 0.9.0 ed EDITOR autonomo insieme. Con EDITOR già residente il nuovo modulo richiede 93.965 byte aggiuntivi. Le cifre riguardano le immagini CPM6.
- Il [progetto](FILES.project) si compila in modalità CePr o Suite. In modalità Suite il client conserva l’adattatore APP2 per i progetti FILES precedenti. Per la vecchia compilazione da riga di comando usare il tag `v3.7.0`.

## Collaudo di FILES 0.10.0 RC1

Il modulo caricato da solo nella Shell ha superato le prove di apertura, F2, F3, omonimia e scarto dopo salvataggio. Con otto revisioni iniziali, il passaggio da FILES all’editor e il ritorno non hanno generato richieste per ricostruire la selezione tramite `revision_of`.

Nel client integrato il [test FILES](../../11_BUILD/port/test_files.py) copre anche il caricamento da zero, un errore simulato di lettura, un errore di scrittura dopo F3 e una revisione esterna. Ripeterlo da `Project` con `python3 11_BUILD/port/test_files.py` e con `--ram`. Le ulteriori prove nel browser hanno verificato ordinamento, cambio pagina, filtro, rinomina e cancellazione della copia. Una revisione di un testo da 16 KiB ha conservato il contenuto atteso byte per byte. Dopo il rifiuto di un file di 4 MiB più un byte, l’elenco è rimasto utilizzabile. La prova di aggiornamento dalla 3.7.0 ha usato un profilo temporaneo con cinque risorse.

**Da verificare su tablet e Tang Nano 20K.** Caricare solo FILES, eseguire `FILES RUN`, aprire una risorsa, salvare con F2 e creare una copia omonima con F3. Esc deve riaprire la scheda dell’ultimo ID. Ripetere con DEV ed EDITOR residenti e controllare il ritorno alla Shell dopo BREAK.
