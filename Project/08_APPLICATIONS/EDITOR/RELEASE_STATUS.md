# EDITOR 0.10.0 · CePrUgna Virtual

Il 28 dicembre 2026 Maurizio ha confermato nel browser il funzionamento di EDITOR 0.10.0 RC1 (`48af6fb`), che include le modifiche al campo Text della prima fase (`86a5520`). La [Unified 3.7.0 STABLE](../../COLLAUDO370.md) usa gli stessi binari per il modulo autonomo e per DEV 0.11.0. Il 29 dicembre 2026 Maurizio ha confermato nel browser il funzionamento della suite 3.7.0 RC1 e ha approvato la promozione a STABLE.

Il catalogo conserva anche EDITOR 0.9.0, incluso nella [3.6.0 STABLE](../../COLLAUDO360.md), per i progetti che richiedono quella versione.

## Cosa cambia

- Prima del salvataggio **l’intestazione** mostra `New document`. Dopo l’apertura o il salvataggio mostra ID e nome. Un nome lungo viene abbreviato solo sullo schermo. L’asterisco segnala le modifiche in attesa di salvataggio.
- Al primo salvataggio con **F2 o Ctrl+S** restano descrizione e soggetti facoltativi prima del nome obbligatorio. Anche un documento nuovo vuoto può essere salvato. `SAVED` conferma che la pubblicazione ha restituito un nuovo ID. Su una risorsa già salvata senza modifiche compare `UNCHANGED` e l’ID resta invariato.
- Con **F3** la copia confermata diventa la risorsa corrente anche in caso di omonimia. Esc annulla la maschera e conserva la risorsa di partenza.
- Nel **browser** restano la protezione del testo in attesa di inserimento e la possibilità di incollare più righe introdotte nella prima fase. Vedi la [guida al campo Text](../../90_DOCUMENTATION/UI.md#campo-text-di-editor-nel-browser).

## Modulo e costo

EDITOR.bin occupa 229.214 byte, 1.193 in più della 0.9.0. SHA-256 `cc48d642689c753298d8724ba21d74663d1201980275960a65c17b4be73b6cfe`. Il [modulo DEV ricompilato](../DEV/RELEASE_STATUS.md) cresce di 1.085 byte. FILES continua a richiamare EDITOR per ID.

All’apertura di una risorsa EDITOR richiede il nome a FILE una volta. Se il nome non è disponibile, l’ID rimane visibile. Il primo salvataggio e F3 leggono il nome confermato da RESOURCESAVE. Le revisioni ereditano il nome. L’intestazione riutilizza NAMEBUF e il buffer di uscita delle righe, senza ulteriori letture durante la digitazione. Le quattro operazioni pubbliche, il formato dei dati e lo schema dell’archivio restano invariati.

## Collaudo di EDITOR 0.10.0 RC1

Caricati separatamente nella Shell della VM, EDITOR e DEV hanno superato le prove di primo salvataggio, revisione, F2 senza modifiche e copia. Con EDITOR sono stati verificati anche OPEN per ID e un nome UTF-8 lungo conservato per intero da F3.

Nel client integrato, `11_BUILD/port/test_editor.py` verifica gli ID e il testo in EDITOR, DEV e FILES. `11_BUILD/port/test.py` controlla avvio offline, compilazione e riapertura dell’archivio. Entrambi sono stati eseguiti in Chromium con IndexedDB e con `--ram`. Il passaggio dallo ZIP della prima fase a questa candidata è stato verificato nello stesso percorso con un profilo temporaneo, confrontando ID, nomi, tipi e contenuti di cinque risorse. Vedi i [comandi di verifica](../../README.md#build-and-test).

Con un profilo simulato di 40 colonne, ID, nome abbreviato e avviso di modifiche restano nella prima riga del terminale. Con un errore simulato in scrittura, F2 conserva le modifiche e consente di riprovare. Un errore di F3 mantiene nome e ID di partenza. La compilazione dal catalogo DEV ha riprodotto i binari di EDITOR in modalità Suite e di DEV in modalità CePr.

Collaudo automatico su Virtual. Restano da verificare l’uso su tablet fisico e sulla Tang Nano 20K.
