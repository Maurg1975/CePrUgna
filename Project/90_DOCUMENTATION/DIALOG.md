# DIALOG 0.1.0 STABLE · API CePr

Una schermata DIALOG utilizza una FORM 0.2.0 STABLE. FORM gestisce la geometria, il focus, gli eventi da tastiera, il ridisegno selettivo e il cursore. DIALOG definisce i contenuti e interpreta le scelte. L'applicazione possiede i dati e l'unico ciclo EVENT AWAIT. Le dipendenze compilate per questo progetto sono in lib. L'elenco delle direttive USE del chiamante è in src/DLGDEMO.project.

## Scelte e risultati

| KIND | Categoria | Pulsanti in ordine | PRIMARY per START |
|---|---|---|---|
| 1 | Informazione | OK | `""` |
| 2 | Avviso | OK | `""` |
| 3 | Errore | OK | `""` |
| 4 | Conferma | Cancel, azione | Verbo esplicito, ad esempio `"Delete"` |
| 5 | Modifiche in sospeso | Cancel, Discard, Save | `""` |

Il primo pulsante riceve il focus. RESULT restituisce un U16. Il valore 0 indica una scelta ancora in sospeso, 1 indica OK o l'azione principale, 2 indica annullamento, 3 indica Discard nel tipo 5. Il chiamante distingue OK, azione principale e Save tramite il tipo di dialogo. Esc produce sempre 2 nel dialogo. Una scelta è definitiva fino a CLOSE.

## Esempio di configurazione

Il frammento presuppone che l'applicazione abbia ottenuto le dimensioni effettive del terminale. Le variabili numeriche sono U16. Titolo, testo e verbo sono STR.

```text
DIALOG OPEN_UI ST COLS ROWS 4 "FILES  /  Delete this resource?"
IF NE ST 0
    RETURN
END
DIALOG PARAGRAPH ST "Appunti     ID 700001     text/x-cepr"
IF EQ ST 0
    DIALOG PARAGRAPH ST "Deleting this resource cannot be undone."
END
IF EQ ST 0
    DIALOG START ST "Delete"
END
IF EQ ST 0
    DIALOG PAINT ST
END
```

Dopo OPEN_UI riuscito, il chiamante deve eseguire CLOSE su tutti i percorsi di uscita, compresi quelli di errore. In caso di OPEN_UI fallito, lasciare la schermata esistente al suo proprietario.

| Chiamata | Effetto |
|---|---|
| `DIALOG OPEN_UI ST COLS ROWS KIND TITLE` | Apre una FORM e centra un'area di 60×13 celle. Richiede almeno 64×16. Titolo da 1 a 60 celle. |
| `DIALOG PARAGRAPH ST S` | Aggiunge un paragrafo. Va a capo preferendo gli spazi e divide le parole troppo lunghe su confini UTF-8. |
| `DIALOG START ST PRIMARY` | Richiede almeno un paragrafo, configura i pulsanti e avvia FORM. Solo il tipo 4 richiede un verbo da 1 a 16 celle diverso da Cancel. |
| `DIALOG PAINT ST` | Disegna la schermata al primo uso, poi i soli controlli modificati. |
| `DIALOG STEP ST` | Elabora l'ultimo evento già decodificato da INPUT. Non legge dal collegamento. |
| `DIALOG RESULT R` | Legge la scelta prima della chiusura. Consultarla soltanto dopo chiamate riuscite. |
| `DIALOG CLOSE ST` | Chiude la FORM acquisita, ripristina colori e cursore e azzera il risultato. Ripetibile a dialogo chiuso. |

## Ciclo e proprietà

1. Conservare nel chiamante l'ID e il contesto dell'operazione. Se è già aperta una FORM, conservarne la bozza e chiuderla. DIALOG occupa la schermata fino a CLOSE. Non sono previste finestre sovrapposte.
2. Configurare il dialogo ed eseguire PAINT. A ogni evento INPUT decodificato con successo eseguire STEP una sola volta e leggere RESULT. Solo se R è 0 continuare con PAINT e l'attesa successiva. Il collegamento e gli eventi degli altri endpoint restano in gestione al chiamante.
3. In caso di chiusura del collegamento o errore interrompere il ciclo e tentare CLOSE, conservando il primo errore. Considerare la risposta valida solo se l'intera sequenza, inclusa la chiusura, è riuscita. Il programma chiamante decide se l'operazione è ancora valida per la risorsa selezionata.
4. Dopo Cancel ridisegnare la schermata di partenza. In FILES la conferma distruttiva parte da Cancel. Verifica sia la scelta sia la chiusura del dialogo prima della scrittura.

## Limiti

Ogni testo deve essere UTF-8 valido, senza controlli, BOM o righe incorporate. I paragrafi vengono copiati. Mantenere invece titolo e verbo accessibili e invariati fino alla chiusura. Un paragrafo accetta al massimo 255 byte. Il corpo intero dispone di quattro righe da 60 celle e di 512 byte inclusi i terminatori NUL. Il conteggio considera un valore scalare Unicode per cella. Gli spazi iniziali di riga sono saltati. Un testo troppo lungo produce errore e impedisce di presentare una richiesta incompleta.

ST vale 0 in caso di successo. I codici locali 1 e 2 indicano rispettivamente stato errato e occupato, 3 un parametro incoerente, 4 capacità esaurita, 5 geometria o larghezza non valida, 6 testo non valido, 7 errore di focus e 8 errore di comunicazione. ST e RESULT hanno significati distinti. Non interpretarli come codici FILE.
