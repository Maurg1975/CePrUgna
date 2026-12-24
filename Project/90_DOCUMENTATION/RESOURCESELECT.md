# RESOURCESELECT 0.14.0 · API CePr

Il selettore visuale apre l'elenco con le ultime versioni ordinate per ID decrescente. L'applicazione può restringere le risorse disponibili passando una clausola FILTER. Il filtro inserito con R si aggiunge alla clausola del chiamante. Confermare il nome vuoto elimina solo il criterio dell'utente. Il cambio di criterio, ordine o storico riparte dalla prima pagina. Annullare la ricerca conserva il risultato precedente.

## Modalità di utilizzo

Per le due nuove funzioni vedi [EDITOR](../08_APPLICATIONS/EDITOR/EDITOR.cepr), routine BROWSE e OPEN_ID. Per la versione 0.13.0 le dichiarazioni di esempio sono in **08_APPLICATIONS/RSDEMO/RSDEMO.project** e il ciclo dell'applicazione in **08_APPLICATIONS/RSDEMO/RSDEMO.cepr**, funzione HOST. L'ID è U32, dimensioni e stati sono U16. Il chiamante rilascia la propria FORM e termina eventuali richieste FILE e SEARCH prima di aprire il selettore.

| Chiamata | Effetto |
| --- | --- |
| `RESOURCESELECT CHOOSE_NAV RID FILTER` | Negozia il terminale. I consulta la scheda, Invio restituisce l'ID e conclude la scelta |
| `RESOURCESELECT CHOOSE_NAV_HOST RID FILTER COLS ROWS` | Come CHOOSE_NAV con geometria già disponibile |
| `RESOURCESELECT PICK_HOST RID FILTER COLS ROWS` | I consulta in sola lettura. Invio consegna l’ID e sospende l’elenco grafico. Dopo l’editor, usa RESUME a dati invariati o REFRESH con il nuovo ID |
| `RESOURCESELECT ID_HOST RID COLS ROWS` | Chiede un U32 positivo in decimale senza zeri iniziali. Il chiamante verifica esistenza e tipo. La chiamata invalida un’eventuale pagina sospesa |
| `RESOURCESELECT BROWSE_HOST RID FILTER COLS ROWS` | Sospende l'elenco e restituisce lo stesso ID per Invio e I. Con N restituisce stato 5. Il chiamante apre la scheda o la form di creazione |
| `RESOURCESELECT RESUME RID` | Riprende la pagina in memoria, dopo consultazione o annullamento senza modifiche |
| `RESOURCESELECT REFRESH RID TARGET` | Rilegge il risultato con gli stessi criteri. Cerca TARGET, oppure la selezione precedente se TARGET è zero |

ID_HOST e BROWSE_HOST richiedono un terminale di almeno 80 colonne e 30 righe. PICK_HOST e le varianti CHOOSE_NAV conservano la compatibilità con il percorso testuale sotto questa soglia. Il percorso testuale termina dopo la scelta e non crea una pagina sospesa. Restano disponibili le funzioni console CHOOSE, CHOOSE_BY, CHOOSE_HOST, CHOOSE_MENU e CHOOSE_MENU_HOST.

## Risultato

Leggere `RESOURCESELECT LAST_STATUS ST` subito dopo il ritorno. LAST_ID, LAST_ERROR e LAST_REMOTE forniscono rispettivamente ID, errore locale e stato remoto. L'ID di ritorno è valido solo con stato 1.

| ST | Significato |
| --- | --- |
| 1 | ID consegnato. In BROWSE_HOST e PICK_HOST grafici il contesto è sospeso |
| 2 | Uscita o selezione annullata |
| 3 | Errore. Consultare LAST_ERROR e LAST_REMOTE |
| 4 | Risultato vuoto confermato in modalità selezione |
| 5 | Richiesta di nuova risorsa in esplorazione. ID zero e contesto sospeso |

In modalità di esplorazione il chiamante gestisce gli stati 1 e 5. Può consultare RESOURCEINFO, poi riprendere la selezione. RESUME e REFRESH possono restituire di nuovo una richiesta 1 o 5. Dopo l'uscita o una nuova sessione il contesto precedente non è più disponibile. Ogni istanza conserva una sola sessione sospesa in memoria, senza persistenza dopo lo scaricamento del modulo.

## Gestione della posizione

- Nella pagina corrente i testi e le anteprime sono in memoria. Cambiare riga non avvia letture FILE o SEARCH. La posizione è identificata dall'ID, anche in presenza di omonimi.
- Il cursore di ricerca e la selezione sono distinti. Si conservano i cursori e le righe selezionate delle ultime 16 pagine precedenti e l'ID della pagina successiva appena lasciata. Per spostarsi ancora più indietro si ripercorrono i cursori dalla prima pagina. Le pagine ricostruite oltre questa finestra possono ripartire dalla prima riga.
- Prima della consegna viene verificata l'appartenenza al risultato attivo. Se l'ID esce dal risultato, il selettore aggiorna l'elenco e attende una nuova scelta.
- REFRESH ricalcola la posizione scorrendo le pagine ordinate. Il costo cresce con la distanza dalla prima pagina. Se l'ID non è più presente seleziona il successivo nell'ordine corrente o l'ultimo disponibile. RESUME riutilizza la copia locale e va usato soltanto a dati invariati.
- L'elenco usa FORM 0.2.0 e LISTVIEW 0.1.0. Le schede grafiche sono affidate a RESOURCEINFO 0.1.1. In BROWSE_HOST la scheda è responsabilità del chiamante. In CHOOSE_NAV la apre direttamente RESOURCESELECT in sola lettura.
