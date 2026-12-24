# Catalogo e ricerca — specifica della Unified 2.6.0

Riferimento storico. Le istruzioni di migrazione e i nomi di database riguardano la 2.6.0. Per la versione attuale consulta [il formato v3](DATABASE_BACKUP_FORMAT_v3_CRM_RC1.md).

## Confini del sistema
La Tang Nano 20K esegue OS, applicazioni e librerie native; il Browser Client possiede IndexedDB e svolge le operazioni FILE, la ricerca e l'amministrazione del catalogo. SEARCHCLI invia espressioni via SEARCH native 0.1.0, LINK FILE opcode 34. Non viene introdotto alcun servizio remoto né una nuova ISA. La CPU non esegue l'indicizzazione. FILE 0.5.5 e Catalog Automation 0.1.0 restano invariati.

## Modello persistente
Database `CePrUgna_FILE_v2_CATALOG_RC1`, versione fisica 3. Store autorevoli: `entries`, `blobs`, `metadata`, `relations`, `subjects`. Lo store `search_index` è derivato, keyPath `entry_id`. Gli ID delle risorse sono U32 positivi; ID 0 nello store derivato è il marcatore interno di generazione, non una risorsa. Il backup v2 (schema logico 2) comprende solo i cinque store autorevoli. Le relazioni impediscono cancellazioni che lascerebbero riferimenti orfani. I soggetti sono normalizzati e ricercabili. PACKAGE usa resource.kind=package e relazione member diretta. Non confondere i package con directory del filesystem.

## SEARCH 0.4.0
Predicati `name`, `subject`, `package`, `id`, `meta`, `content`; NOT precede AND, che precede OR. Operatori espliciti, parentesi e stringhe JSON. Nome e contenuto: sottostringa letterale normalizzata NFC/minuscolo/NFC; soggetto: uguaglianza normalizzata; meta: uguaglianza tipizzata. Risultati per ID crescente, paginati; nessun duplicato. `content` solo per MIME text/* con UTF-8 valido; charset assente ammesso, BOM iniziale ignorato, NUL interno escluso. Limiti: espressione 4096 byte UTF-8, 64 predicati, 16 livelli, content 1–1024 byte; LINK nativo espressione 248 byte, pagina fino a 60. Limiti dettagliati nel riferimento SEARCH_API.md.

La cache contiene versione 1, dimensione e testo normalizzato (o null per dati non validi); massimo 1 MiB raw e 1 Mi di code unit UTF-16. Documenti più grandi idonei restano sul percorso diretto; oltre 16 MiB errore esplicito quando necessario. Il percorso diretto non scrive né legge lo store derivato. L'esecuzione risolve prima i predicati strutturati e legge il BLOB solo se necessario, in batch fino a 8 candidati. Dopo la lettura, decodifica asincrona fuori dalla transazione. Nessuna posting list, trigrammi, ranking, contatori di coverage, planner di selettività, CLASSIFY o estrazione PDF/DOCX delle successive sperimentazioni.

## Coerenza e manutenzione (CAT-018, prima implementazione)
Le mutazioni supportate di BLOB, MIME/charset, commit e delete rimuovono la cache interessata e cambiano il marcatore di generazione nella stessa transazione. Rename, soggetti, relazioni e metadati ordinari non invalidano il testo. Un batch acquisisce la generazione in lettura; la pubblicazione confronta nuovamente il marcatore nella transazione di scrittura. Se è cambiato, non pubblica dati obsoleti. Clear e restore cambiano la generazione; restore ricostruisce solo dati autorevoli. Scritture cache best effort; errori di quota non alterano il risultato diretto. Snapshot per batch, non per l'intera query. Scritture dirette non coordinate a IndexedDB non supportate.

## Istruzioni e riferimenti
Prima di migrare schema 2→3, conserva il backup e chiudi le altre schede. Stesso profilo/origine. Per rollback usa profilo/origine separato e backup precedente. Non cancellare il catalogo corrente. CLEAR INDEX cancella solo dati derivati; BUILD / REFRESH INDEX li prepara in modo incrementale; le query li popolano anche lazy.
- Design SEARCH INDEX (documento storico esterno alla 3.3.0)
- API SEARCH e grammatica (documento storico esterno alla 3.3.0)
- Protocollo nativo (documento storico esterno alla 3.3.0)
- Protocollo FILE (documento storico esterno alla 3.3.0)
- Backup v2 (documento storico esterno alla 3.3.0)
- [Benchmark](../08_RELEASE_VALIDATION/RELEASE_260/BROWSER_BENCHMARK_USER.md)
