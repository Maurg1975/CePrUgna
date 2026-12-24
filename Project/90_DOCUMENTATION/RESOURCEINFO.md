# RESOURCEINFO 0.1.1 · API CePr

## Contratto

La libreria possiede la FORM e il ciclo eventi per la durata della chiamata. Il chiamante conserva il proprio elenco, la pagina e l'ID selezionato, chiude la FORM attiva e termina le richieste FILE o SEARCH pendenti. Passa le dimensioni già negoziate con TERMINAL. Al ritorno può aprire una propria form oppure ridisegnare l'elenco. È ammessa una sola scheda attiva per istanza.

```text
USE RESOURCEINFO 0.1.1
```

Esempio per un chiamante con identificativo U32 e dimensioni U16 già disponibili.

```text
RESOURCEINFO SHOW CODE ID COLS ROWS 0
IF EQ CODE 257
    RESOURCEINFO LAST_STATUS STATUS
    RESOURCEINFO LAST_REMOTE REMOTE
END
```

In **08_APPLICATIONS/RIDEMO/RIDEMO.cepr**, OPEN_CARD e PREVIEW mostrano come interpretare il risultato e riaprire la stessa sezione. La modalità 0 consente la consultazione. La modalità 1 abilita le richieste di gestione. La modalità 2 aggiunge la richiesta di editor per text/plain e text/x-cepr. Il chiamante rimane responsabile dei controlli, delle conferme e di ogni eventuale scrittura.

| Risultato di SHOW o RESUME | Significato |
| --- | --- |
| 0 | Indietro dalla scheda |
| 65 | A, aggiunta di un elemento o impostazione di un metadato |
| 68 | D, eliminazione della risorsa se SECTION vale 0, altrimenti rimozione dell'elemento |
| 69 | E, richiesta di apertura nell'editor |
| 82 | R, richiesta di rinomina |
| 257 | Errore, consultare LAST_STATUS e LAST_REMOTE |

## Contesto della richiesta

| Chiamata CePr | Dato restituito |
| --- | --- |
| `RESOURCEINFO SECTION V` | U16. 0 scheda, 1 proprietà, 2 soggetti, 3 metadati, 4 relazioni |
| `RESOURCEINFO INCOMING DIR` | U16. 1 indica il verso entrante nelle relazioni, 0 il verso uscente o altra sezione |
| `RESOURCEINFO OTHER_ID OTHER` | U32. Estremo opposto nella richiesta di rimozione di una relazione, altrimenti 0 |
| `RESOURCEINFO COPY_KEY N BUF CAP` | U16. Copia soggetto, chiave o tipo di relazione originale. BUF è un indirizzo U32. CAP include il terminatore zero. Riserva 129 byte. Restituisce la lunghezza, 0 senza chiave, 65535 se manca spazio o l'indirizzo è nullo |
| `RESOURCEINFO LAST_STATUS STATUS` | U16. 0 regolare, 1 argomenti o ripresa non validi, 2 geometria insufficiente, 3 trasporto, 4 risposta non valida, 5 servizio FILE, 6 interfaccia |
| `RESOURCEINFO LAST_REMOTE REMOTE` | U16. Stato FILE in caso di errore remoto |
| `RESOURCEINFO RESUME CODE` | Riprende la scheda o la sezione dopo una richiesta lasciata senza effetto. Stessi risultati di SHOW |

Leggi i dati della richiesta prima di SHOW, RESUME o RELOAD. La risorsa principale è l'ID passato a SHOW. Con DIR uguale a 1 la relazione parte da OTHER e arriva all'ID principale. Nel verso uscente parte dall'ID principale e arriva a OTHER. Il tipo va sempre incluso per distinguere collegamenti diversi fra gli stessi due ID.

RESUME riutilizza la pagina in memoria ed è valido solo dopo una richiesta 65, 68, 69 o 82 che abbia lasciato invariati i dati. Con la 0.1.1 usa `RESOURCEINFO RELOAD CODE` dopo una scrittura sulla risorsa ancora presente. La libreria rilegge la testata, ricostruisce i cursori e riposiziona la selezione nella sezione e nel verso correnti, sulla pagina valida più vicina. Il risultato ha lo stesso significato di SHOW. RIDEMO dimostra la versione 0.1.0. La gestione completa di RELOAD è in [FILES](../08_APPLICATIONS/FILES/FILES.cepr). Se la risorsa è stata rimossa torna all'elenco. Nessuna chiamata di RESOURCEINFO modifica l'archivio.

## Componenti

La FORM 0.2.0 contiene LISTVIEW 0.1.0. DIALOG 0.1.0 gestisce la lettura estesa da 64×16 in su. Su terminali più piccoli viene usata una FORM compatta fino al minimo di 52×15. Completano la libreria FILE 0.6.1, INPUT 0.1.0 e TERMINAL 0.1.1. Il solo programma RIDEMO aggiunge SEARCH 0.2.0 per l'elenco.

La selezione verticale aggiorna la LISTVIEW locale. Nel cambio di pagina i cursori sono composti dalla chiave originale e, per le relazioni, dall'altro ID. La finestra contiene 16 cursori recenti. Per tornare più indietro il modulo ricostruisce le pagine a partire dalla prima. Il testo visualizzato è ripulito dai caratteri di controllo e la chiave originale rimane disponibile per COPY_KEY.
