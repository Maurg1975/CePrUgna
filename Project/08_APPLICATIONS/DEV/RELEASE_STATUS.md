# DEV 0.11.0 · CePrUgna Virtual

La [Unified 3.8.0 RC1](../../COLLAUDO380_RC1.md) conserva il binario di DEV della [3.7.0 STABLE](../../COLLAUDO370.md). Il modulo incorpora [EDITOR 0.10.0](../EDITOR/RELEASE_STATUS.md) e occupa 254.521 byte. SHA-256 `a4e7a5d8bb70162dc26c026af26c941eb08d75d59fc9933d82898938a082072d`. Il codice di DEV e BUILD 0.4.0 rimangono invariati.

## Versione STABLE inclusa nella 3.6.0

Maurizio ha confermato nel browser le tre fasi di DEV, inclusi **Use resident** e **Run** della 0.11.0 RC1 (`2326cdf`). La versione consolidata è inclusa in [Unified 3.6.0 STABLE](../../COLLAUDO360.md). Il 28 dicembre 2026 Maurizio ha confermato il funzionamento della suite 3.6.0 RC1 nel browser e ne ha approvato la promozione. Vedi la [guida DEV](../../90_DOCUMENTATION/DEV.md).

## Flusso consolidato

- **B** compila, **D** richiama la diagnostica, **L** usa la build corrente e **A** apre l’archivio CPM5/6. Se la build è sparita o non è valida, **L** segnala l’errore e alla pressione successiva apre l’archivio. I dati della compilazione restano disponibili. Un errore temporaneo di comunicazione consente di riprovare lo stesso ID.
- **Tab** elenca i sorgenti. **E** e **B** aprono la selezione se manca il sorgente. Al primo **F2** restano descrizione e soggetti facoltativi prima del nome obbligatorio. Un tocco esegue il comando. Da tastiera usa la lettera e Invio.
- **P → Tab** mostra le associazioni a pagine di sei, con nome e ID. Scollegare una libreria mantiene in ordine le altre e conserva il file in archivio. **U** scollega l’ultima. Sul terminale a righe usa **L** nel menu P. Una lettura fallita termina il menu senza ripetere l’ultimo comando.
- **F4** al rientro nel menu vuoto riprende la selezione e le opzioni precedenti. Sul terminale a righe usa **R**. DEV verifica con FILE tutti gli ID e i tipi prima di ripristinare lo stato. Il riavvio della VM o lo scaricamento di DEV termina la possibilità di ripresa. Dopo la conferma di `UNLOAD DEV` dal campo Shell, Development ricarica DEV alla prima apertura.
- **Use resident** richiede alla Shell i comandi correnti. **Replace with #ID** chiede conferma, verifica tipo, dimensione e contenuto della risorsa e attende la conferma di UNLOAD e il prompt prima di ripetere LOAD. Dopo UNLOAD la copia residente può andare persa anche se il secondo caricamento fallisce. **Run** richiede un comando RUN senza argomenti e una scelta esplicita.

## Modulo e costo nella 3.6.0 STABLE

Il modulo autonomo, la copia in WEB e quella nel client coincidono. DEV.bin occupa 253.436 byte, 6 in meno della 0.11.0 RC1. SHA-256 `47d9ec70ee0f9f0f25c78bdab54ab666f9bbc8d36ac040272c092456388805a9`.

DEV conserva due elenchi di 60 ID U32 (480 byte complessivi) e un buffer riutilizzabile da 163 byte per le righe. La ripresa verifica fino a 62 riferimenti tramite LINK. La libreria BUILD 0.4.0, l’OS, il protocollo LINK, il formato dell’archivio e il salvataggio condiviso di EDITOR rimangono invariati.

Il client controlla la dimensione prima della lettura e confronta il tipo dichiarato con l’intestazione CPM5/6. Calcola SUM16 e CRC32 una volta per la richiesta. In caso di conflitto conserva la build fino alla decisione o al comando successivo. Prima della sostituzione rilegge l’archivio in blocchi da 64 KiB e confronta tutti i byte con la build già validata. Il limite di 8 MiB per modulo resta invariato.

## Collaudo

Il modulo è stato caricato dalla Shell nella VM prima dell’integrazione. La prova ha coperto lo scollegamento centrale, U, la ripresa dopo Q e dopo LOAD, il progetto con libreria e `PROVA RUN` con risultato 42.

Da Project usa i [comandi di verifica](../../README.md). Il test `11_BUILD/port/test_dev.py` esercita i menu, gli omonimi, le revisioni, gli errori di compilazione, i riferimenti mancanti, le due versioni di un modulo e la sostituzione. Usa profili temporanei con e senza `--ram`. Il [verbale di collaudo](../../COLLAUDO380_RC1.md) distingue i controlli sulla VM dalle prove su tablet e Tang Nano 20K.
