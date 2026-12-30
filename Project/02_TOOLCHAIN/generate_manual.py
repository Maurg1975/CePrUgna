#!/usr/bin/env python3
"""Generate the offline manual from the current source examples and operation index."""
from pathlib import Path
import html, json, re

ROOT=Path(__file__).resolve().parents[1]
def code(text):return '<pre><code>'+html.escape(text)+'</code></pre>'
def example(rel):return code((ROOT/rel).read_text(encoding='utf-8'))
ops=json.loads((ROOT/'11_GUIDE/OPERATIONS.json').read_text(encoding='utf-8'))
rows=''.join('<tr><td><code>'+html.escape(l['name'])+'</code></td><td>'+html.escape(', '.join(l['operations']))+'</td></tr>' for l in ops)
doc=r'''<!doctype html><html lang="it"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>Manuale operativo CePr · EVENTS</title>
<style>:root{font:16px/1.65 system-ui,sans-serif;color:#18333d;background:#f3f5f3}body{max-width:1050px;margin:auto;padding:30px 24px 70px}a{color:#096d5b}h1{font-size:34px;line-height:1.2;margin-bottom:8px}h2{margin-top:48px;padding-top:12px;border-top:1px solid #cbdad2}h3{margin-top:25px}nav{padding:18px;background:#e5f2ec;border-radius:8px}nav a{margin-right:17px;white-space:nowrap}pre{background:#132b34;color:#e8f4ef;padding:18px;border-radius:8px;overflow:auto;font-size:13px;line-height:1.65}code{font-family:ui-monospace,Consolas,monospace}table{border-collapse:collapse;width:100%;font-size:14px}td,th{padding:10px;border-bottom:1px solid #cbdad2;text-align:left;vertical-align:top}th{background:#e5f2ec}.note{border-left:4px solid #16866e;padding:12px 18px;background:white}.muted{color:#58717b}@media(max-width:600px){h1{font-size:28px}body{padding:20px 15px}table{font-size:12px}td,th{padding:7px}}@media print{body{max-width:none;padding:0}nav{display:none}pre{white-space:pre-wrap;color:#111;background:#eee}h2{break-after:avoid}a{color:inherit}}</style></head><body>
<p><a href="../02_TOOLCHAIN/START_EDITOR.html">← Apri l’editor CePr</a></p>
<h1>Programmare con CePr</h1><p class="muted">Progetto CePrUgna · Manuale CC BY 4.0 · Esempi Apache 2.0 · <a href="../WEB/licenze.html">Licenze e crediti</a></p><p class="muted">Unified 3.9.0 STABLE · CePr 0.17.7 · OS 0.16.0 · Virtual e USB</p>
<p>Apri <a href="../../CePrUgna.html">CePrUgna</a> con un doppio clic. Prima di cambiare versione, esporta un backup dall’archivio che usi di solito. I dati dipendono dal browser e dall’origine. Il file locale e il sito possono avere archivi diversi.</p>
<nav><a href="#start">Primo programma</a><a href="#editor">Editor e file</a><a href="#selezione">EDITOR, DEV e FILES</a><a href="#dev340">Compilare con DEV</a><a href="#interfacce">Form e librerie</a><a href="#catalogsearch">Catalogo e ricerca</a><a href="#language">Linguaggio</a><a href="#io">I/O e sessioni</a><a href="#events">Eventi</a><a href="#libraries">Librerie</a><a href="#cli">CLI</a><a href="#reference">Riferimenti</a></nav>
<p>Questa guida descrive il compilatore corrente e il percorso dal sorgente al client.
L’editor e la CLI utilizzano gli stessi core JavaScript. Language 0.17.2 corregge il caricamento degli indirizzi STR/U32 usati da TEXTCOPY e COMPARE,
preservando entrambi gli operandi e lo stack. Include la correzione STORE della 0.17.1;
CePr 0.17.7 conserva queste correzioni e introduce ottimizzazioni di MEM COPY/FILL, SEQ e TEXT. La Unified contiene anche OS, firmware e Browser Client. Le prove precedenti sono storiche; non costituiscono un collaudo fisico del CRM 3.0.0.
Le specifiche ABI dettagliate sono incluse come riferimenti.</p>
<h2 id="start">1. Il primo programma</h2>
<ol><li>Apri <a href="../../CePrUgna.html">CePrUgna</a> e scegli <strong>All modules</strong>.</li>
<li>Cerca HELLO e seleziona <strong>Hello, world!</strong>. Il client avvia il computer, carica il programma e lo esegue.</li>
<li>Leggi il saluto e i numeri da 0 a 2. Quando ricompare il prompt, scegli <strong>Home</strong>.</li>
<li>Per modificare il sorgente usa <strong>Development</strong>. L’<a href="../02_TOOLCHAIN/START_EDITOR.html">editor del compilatore</a> è anche disponibile come strumento separato per produrre file locali.</li></ol>
<p>L’editor compila localmente; non apre connessioni verso il Tang. Il Browser Client della Unified gestisce caricamento ed esecuzione.</p>
<h3>Progetto HELLO.project</h3>{{example 06_EXAMPLES/START/HELLO.project}}
<h3>Sorgente HELLO.cepr</h3>{{example 06_EXAMPLES/START/HELLO.cepr}}
<h2 id="editor">2. Lavorare nell’editor</h2>
<table><tr><th>File / comando</th><th>Uso</th></tr>
<tr><td><code>.project</code></td><td>Nome e versione del modulo o della libreria, comandi pubblici e dipendenze USE.</td></tr>
<tr><td><code>.cepr</code></td><td>Sorgente del programma. Usa Apri sorgente / Scarica sorgente.</td></tr>
<tr><td><code>.cpl.json</code></td><td>Libreria compilata. Importa tutti i pacchetti necessari, incluse le dipendenze transitive.</td></tr>
<tr><td><strong>Salva lavoro</strong></td><td>Esporta un <code>.cepr-workspace.json</code> contenente progetto, sorgente e librerie. Apri lavoro ripristina l’intero insieme.</td></tr>
<tr><td><strong>PASTE</strong></td><td>Comando LOAD con lunghezza e SUM16, seguito dal payload esadecimale. È il file da caricare nel client.</td></tr>
<tr><td><strong>BIN / ASM / Progetto SDK</strong></td><td>Binario modulo, assembly completo e progetto SDK generato. L’assembly è un risultato consultabile; l’editor corrente modifica sorgenti CePr.</td></tr></table>
<p>Ogni modifica a sorgente, progetto o librerie invalida i risultati precedenti. In caso di errore i download compilati restano disabilitati. I salvataggi del sorgente e del lavoro restano disponibili.</p>
<p><strong>Ctrl/Cmd + Invio</strong> compila; Tab inserisce quattro spazi; Esc esce dal campo di testo.
Cambiare esempio o aprire un file che sostituisce testo modificato richiede conferma.
Una bozza locale viene salvata quando il browser lo consente e viene proposta al successivo avvio.
La disponibilità delle bozze su file locali dipende dal browser: <strong>Salva lavoro è il modo per conservare una copia esplicita</strong>.
Se Copia PASTE è bloccato, usa Scarica PASTE o copia il testo selezionato.</p>
<p>L’editor mostra la dimensione e i controlli di compilazione; per i limiti di caricamento e memoria consultare l’OS corrente.
La compilazione non dimostra da sola il funzionamento fisico del programma.</p>
<h3 id="rsave">EDITOR e salvataggio con RSAVE</h3>
<p>Con <code>EDITOR NEW</code> si scrive subito un testo semplice. <code>DEV NEW</code> oppure <code>DEV RUN</code> seguito da N e Invio crea un sorgente CePr. Il nome è libero. Se salvi due documenti chiamati <code>PROVA.cepr</code>, quello creato dalla Shell avrà tipo <code>text/plain</code> e quello creato da DEV avrà tipo <code>text/x-cepr</code>. Entrambi usano UTF-8. Il tipo è indicato in sola lettura.</p>
<p>Nel browser puoi incollare più righe nel campo <strong>Text</strong>. Con <strong>Insert</strong> le inserisci nel documento, con <strong>F2</strong> le inserisci e avvii il salvataggio. Le righe vuote e l’eventuale accapo finale vengono conservati. Il limite per inserimento è 64 KiB in UTF-8. Se rimane testo nel campo, il primo Esc mostra un avviso e il secondo lo scarta. Eventuali modifiche già inserite nel documento richiedono una conferma separata prima di uscire.</p>
<ol><li>Premi F2 oppure Ctrl+S. Al primo salvataggio si apre RSAVE.</li><li>Descrizione e soggetti sono facoltativi. Separa i soggetti con virgole. Avanza con Invio o Tab e torna indietro con Maiusc+Tab.</li><li>Inserisci il nome obbligatorio e conferma con F2. Esc annulla la maschera e conserva le modifiche nell’editor.</li></ol>
<p>Prima del primo salvataggio l’intestazione mostra <code>New document</code>. Dopo il salvataggio mostra l’ID e il nome della risorsa attiva. F2 mostra <code>SAVED</code> quando salva una nuova risorsa o una revisione. Se il documento è già salvato e il testo è invariato, F2 mostra <code>UNCHANGED</code> e mantiene lo stesso ID. F3 apre Salva con nome e crea un originale indipendente, con un nuovo ID anche in caso di omonimia. Le successive revisioni partiranno dalla copia. Con Esc esci dall’editor. Se ci sono modifiche da scartare, conferma con un secondo Esc.</p>
<h3 id="selezione">Scegliere una risorsa</h3>
<p>In CePrUgna apri <strong>Guide → Examples and source files → Try EDITOR with examples</strong>. Se l’archivio è vuoto vengono create 16 risorse. FILES incorpora la stessa libreria EDITOR usata da DEV. Per modificare una risorsa dalla scheda basta caricare FILES e premere E.</p>
<table><thead><tr><th>Comando</th><th>Invio nell’elenco</th><th>I</th><th>Ritorno</th></tr></thead><tbody>
<tr><td><code>EDITOR BROWSE</code></td><td>Apre il testo o il sorgente</td><td>Consulta la scheda</td><td>Esc dal documento torna all’elenco. Un secondo Esc dall’elenco esce.</td></tr>
<tr><td><code>DEV RUN</code>, poi Tab oppure C o S e Invio</td><td>Seleziona l’ID per il menu</td><td>Consulta la scheda</td><td>Esc dall’elenco conserva la selezione precedente. L’editor torna al menu DEV.</td></tr>
<tr><td><code>FILES RUN</code></td><td>Apre la scheda operativa</td><td>Apre la stessa scheda</td><td>Esc dalla sezione torna alla scheda, poi all’elenco e infine alla Shell.</td></tr>
</tbody></table>
<p>L’elenco mostra inizialmente le ultime versioni per ID decrescente. ↑ e ↓ restano nella pagina. PagSu e PagGiù cambiano pagina. Home riporta alla prima pagina, Fine all’ultima riga visibile. I nomi possono coincidere. Controlla ID, tipo, descrizione e soggetti prima di aprire il documento.</p>
<p><strong>R</strong> apre i criteri di ricerca. Per eliminare il filtro scegli il nome e conferma il campo vuoto. Il tipo richiesto dall’applicazione resta valido. <strong>O</strong> inverte l’ordine, <strong>T</strong> mostra o nasconde le versioni precedenti e <strong>D</strong> sceglie un ID della pagina. Usa R e il criterio ID per cercare altrove.</p>
<p><code>EDITOR OPEN</code> chiede un intero da 1 a 4294967295 senza zeri iniziali. <code>EDITOR OPEN 42</code> lo riceve direttamente. Entrambi tornano alla Shell. In BROWSE il documento chiuso senza scritture restituisce la pagina in memoria. Dopo F2 o F3 l’elenco viene riletto e seleziona il nuovo ID se corrisponde al filtro. Se il documento contiene modifiche non salvate, il primo Esc avvisa e il secondo le scarta.</p>
<p>Nel menu <strong>DEV</strong> usa <strong>Tab</strong> o <strong>All sources</strong> per elencare tutti i sorgenti. C limita la scelta ai sorgenti CePr e ai workspace, S ai testi semplici e agli assembly. E apre l’editor, B compila e D mostra la diagnostica. Per una prova scegli il sorgente <em>Appunti</em> con tipo <code>text/x-cepr</code> e compila con B e Invio. Controlla il messaggio BUILD OK.</p>
<h3 id="dev340">Compilare con DEV 0.11.0</h3>
<p>Scegli <strong>Development</strong> nella schermata iniziale. Tocca una volta il comando o digita la lettera e premi Invio. Se manca il sorgente, E e B aprono l’elenco completo e proseguono dopo la conferma. Anche <code>DEV EDIT</code> e <code>DEV BUILD</code> usano questo elenco. Per importare copie di file locali usa il pannello <strong>DEV · Import and export</strong>. L’importazione crea nuovi ID.</p>
<table><tr><th>Comando</th><th>Funzione</th></tr>
<tr><td>N, C, S, E</td><td>Crea un sorgente, seleziona un sorgente CePr, seleziona un testo o modifica la selezione.</td></tr>
<tr><td>P → P, F, R</td><td>P cerca .project oppure .sdk-project in modalità SDK. F mostra tutti i testi semplici. Conferma il progetto con Invio. R lo scollega.</td></tr>
<tr><td>P → A, U, T</td><td>A aggiunge una libreria CPL, U stacca l’ultima e T attiva o disattiva il catalogo di 61 pacchetti.</td></tr>
<tr><td>P → Tab</td><td>Mostra le librerie associate. N e P cambiano pagina. Controlla l’ID e scegli la riga da scollegare. Esc annulla. Il file rimane in archivio.</td></tr>
<tr><td>F4 nel menu principale</td><td>Alla riapertura di DEV nella stessa sessione, riprende la selezione e tutte le opzioni dopo aver controllato gli ID. Se un riferimento manca o ha un tipo incompatibile la ripresa si ferma. X nel menu P azzera le opzioni memorizzate.</td></tr>
<tr><td>P → M, O</td><td>M elenca le modalità. O mostra i prodotti previsti dalla modalità. Tocca una voce o digita il numero e premi Invio. Esc annulla. Se cambi modalità e il prodotto è incompatibile, DEV avvisa e ripristina Auto. Auto salva il prodotto principale in archivio. Dal pannello puoi scaricare gli altri file sul dispositivo prima della build successiva.</td></tr>
<tr><td>P → X, Esc</td><td>X ripristina le opzioni iniziali. Esc torna al menu. Cambiando sorgente le opzioni restano valide fino al ripristino o al successivo DEV RUN.</td></tr>
<tr><td>B, D</td><td>B mostra subito il risultato con l’ID del sorgente oppure il dettaglio dell’errore. D richiama la diagnostica.</td></tr>
<tr><td>L</td><td>Carica il modulo indicato se il sorgente e le opzioni sono ancora quelli della build. Altrimenti apre la scelta in archivio. Se la build è mancante o non valida, premi di nuovo L per scegliere un altro modulo.</td></tr>
<tr><td>A nel menu principale</td><td>Scegli un modulo CPM5 o CPM6 salvato. Controlla l’ID e conferma con Invio. Esc annulla. Puoi usare A anche dopo un riavvio se l’archivio è persistente.</td></tr></table>
<p>Attendi <code>LOADED</code> e il prompt, poi scegli <strong>Run</strong> se disponibile o digita uno dei comandi indicati dalla Shell. Se compare <code>ERR NAME EXISTS</code>, <strong>Use resident</strong> mostra i comandi del modulo in memoria. <strong>Replace with #ID</strong> chiede conferma prima di scaricarlo e riprovare con la build indicata. Dopo <code>UNLOAD</code> lo stato in memoria è perso anche se il caricamento fallisce.</p>
<h4>Un progetto con una libreria personale</h4>
<ol><li>Premi <strong>Add 5 examples</strong> una sola volta. Seleziona DOPPIO.cepr con C e compila con B. Annota l’ID di DOPPIO.cpl.json.</li>
<li>Con C seleziona PROVA.cepr. Apri P e scegli ancora P per associare PROVA.project. Con A seleziona la libreria appena creata. Premi Esc.</li>
<li>Premi B e poi L. Quando il modulo è caricato, invia <code>PROVA RUN</code> alla Shell. Il risultato atteso è <strong>42</strong>.</li></ol>
<p>CePr accetta anche lavori .cepr-workspace.json con i propri pacchetti. SDK usa il progetto SDK con l’assembly locale. ASM assembla direttamente. OS e ROM generano le immagini binarie di sistema. Suite applica i passaggi speciali di EDITOR, FILES 0.9.0 e MUSICDEMO. FILES 0.10.0 si compila direttamente in modalità CePr o Suite. Il caricamento L esclude immagini grezze, librerie e testi.</p>
<p>Il client compila localmente con CePr 0.17.7. BUILD 0.4.0 invia via LINK gli ID e le opzioni. Per i progetti precedenti resta disponibile BUILD 0.3.0. Consulta la <a href="../90_DOCUMENTATION/DEV.md">guida DEV</a> e le <a href="../09_LIBRARIES/BUILD_v0.4.0/README.md">API di BUILD</a>.</p>
<p>In <strong>FILES</strong>, N crea un testo vuoto. Sulla scheda E modifica i documenti compatibili. Esc riapre la scheda dell’ultimo ID salvato, anche dopo F3 o se si scartano modifiche successive. R rinomina e D chiede di eliminare la risorsa. Entra in Soggetti, Metadati o Relazioni per usare A e D sulla singola voce. Tab cambia il verso delle relazioni. La conferma parte da Cancel. Tab o → seleziona l’azione, Invio la esegue. Le risorse collegate restano protette da DELETE RESTRICT.</p>
<h3 id="interfacce">Form e librerie per le applicazioni</h3>
<p>FORM è il contenitore della schermata. Registra etichette, campi, pulsanti e una LISTVIEW. FORM gestisce il focus e il cursore del campo. TEXTINPUT conserva il documento dell’editor. Il programma decide quando validare, scrivere i dati o aprire una schermata diversa.</p>
<p>Prima di passare a una scheda, una conferma o una maschera di salvataggio, chiudi la form attiva e completa le richieste pendenti. Mantieni un solo lettore degli eventi. Vedi <a href="../90_DOCUMENTATION/UI.md">guida alle API di interfaccia</a> e <a href="../90_DOCUMENTATION/RSAVE.md">EDITOR e salvataggio</a>. Esempi completi in <code>08_APPLICATIONS</code>.</p>
<p>Usa 80×30 o 170×48 per le schermate grafiche. Su terminali più piccoli EDITOR e DEV conservano il percorso testuale di selezione. FILES richiede 80×30 e la maschera di salvataggio almeno 68×25.</p>
<p>Il Browser Client è il servizio di catalogazione: CePrUgna accede attraverso LINK. Le risorse hanno ID persistenti, contenuto BLOB, metadati tipizzati, relazioni e soggetti. PACKAGE 0.2.0 gestisce gruppi di risorse; SEARCH 0.5.0 espone le nuove viste; SEARCHCLI legacy usa ancora l’opcode 34. La ricerca è eseguita nel browser, non nella CPU Tang.</p>
<pre><code>content:"perceptron"
subject:"fpga" AND NOT name:"bozza"
package:55 AND content:"DEFINE"</code></pre>
<p>SEARCH 0.5.0 usa una cache persistente del testo normalizzato NFC/minuscolo/NFC, non un indice invertito. RS usa per default ID decrescente. SEARCH applica il filtro globale sulle revisioni prima di contare e paginare; l’opcode legacy mantiene il comportamento precedente. Nessun ranking o estrazione PDF/DOCX. I documenti UTF-8 idonei fino a 1 MiB sono memorizzabili nella cache; per gli altri si usa la lettura diretta, con limite di ricerca di 16 MiB per documento idoneo. INDEX MAINTENANCE consente CLEAR INDEX e BUILD / REFRESH INDEX. L’indice è derivato, escluso dai backup e invalidato atomicamente con le modifiche del contenuto.</p>
<p class="note">CRM usa IndexedDB schema 4, DB CePrUgna_FILE_CRM_BACKUP_RC1, backup v3. Non migra gli archivi 2.9.0 e non accetta backup v1/v2. Prima del restore salva l’archivio corrente, disconnetti la CPU e chiudi tutte le altre schede. Il ripristino sostituisce integralmente lo stato, incluso il generatore degli ID; gli indici SEARCH vengono invalidati. Limiti: 64 MiB BLOB, 96 MiB JSON, 250.000 righe.</p>
<p>Approfondimenti: <a href="../90_DOCUMENTATION/CATALOG_SEARCH_2.6.0.md">specifica catalogo e ricerca</a>, <a href="../08_RELEASE_VALIDATION/RELEASE_260/BROWSER_BENCHMARK_USER.md">benchmark del 29 novembre</a>.</p>
<h3 id="crm">Modello delle risorse CRM</h3>
<p>Una risorsa pubblicata ha ID e byte immutabili; nome, metadati descrittivi e relazioni rimangono modificabili. F2 dopo modifiche crea un nuovo ID e una relazione <code>revision_of</code>; sulle risorse esistenti F2 senza modifiche non pubblica. DEV acquisisce il nuovo ID e BUILD pubblica il prodotto con <code>built_from</code> verso gli ID del sorgente, del progetto e dei pacchetti espliciti, anche se la VERSION dichiarata dall’autore resta invariata.</p>
<p>In RS le ricerche per nome, soggetto, metadato e pacchetto mostrano di default le risorse senza <code>revision_of</code> entranti; se ci sono più rami terminali sono tutti visibili. ID esatto, full-text e ricerca booleana conservano lo storico. Il Resource Browser grafico resta in vista completa. Compilazioni ripetute non si nascondono a vicenda. La cancellazione è consentita soltanto per risorse senza alcuna relazione. La rimozione esplicita di una relazione può rendere una revisione nuovamente terminale.</p>
<p>Le revisioni salvate con RSAVE conservano nome, descrizione e soggetti. EDITOR mantiene il tipo e usa UTF-8. Le altre relazioni non vengono duplicate automaticamente. I programmi che usano il protocollo FILE precedente conservano le proprie regole di ereditarietà. Il backup è uno snapshot di tutto lo stato autorevole, non una copia di singole risorse; la copia di una risorsa non implica copia delle relazioni. Vedi <a href="../01_ARCHITECTURE/CePrUgna_Resource_Model_v0.3.0_DRAFT.docx">specifica matematica CRM 0.3.0 DRAFT</a> e <a href="../90_DOCUMENTATION/DATABASE_BACKUP_FORMAT_v3_CRM_RC1.md">formato backup v3</a>.</p>
<h2 id="language">3. Elementi del linguaggio</h2>
<p>Una istruzione per riga. <code>;</code> introduce un commento fuori dalle stringhe.
Gli identificatori vengono normalizzati in maiuscolo; i testi fra virgolette mantengono il contenuto.
I blocchi si chiudono con <code>END</code>. È possibile qualificare l’operazione:
<code>CONSOLE LINE</code> oppure la forma breve <code>LINE</code>, quando non è ambigua.</p>
<table><tr><th>Tipo</th><th>Valori / impiego</th></tr>
<tr><td>BYTE</td><td>0…255, dati binari e buffer di I/O.</td></tr><tr><td>U16</td><td>Intero senza segno a 16 bit.</td></tr>
<tr><td>S16</td><td>Intero con segno a 16 bit; confronti e stampa seguono il segno.</td></tr>
<tr><td>U32</td><td>Intero senza segno a 32 bit, anche per indirizzi secondo le API previste.</td></tr>
<tr><td>STR</td><td>Riferimento a testo terminato da NUL.</td></tr><tr><td>VOID</td><td>Funzione senza risultato.</td></tr></table>
<pre><code>VAR COUNT U16 0
ARRAY BUFFER BYTE 255 0

DEFINE RUN
    VAR I U16 0
    SET COUNT 3
    WHILE LT I COUNT
        CONSOLE PRINT I 10
        CONSOLE NL
        ADD I 1
    END
    IF EQ COUNT 3
        CONSOLE LINE &quot;Tre&quot;
    ELSE
        CONSOLE LINE &quot;Altro&quot;
    END
    RETURN
END</code></pre>
<p><code>VAR</code> e <code>ARRAY</code> fuori dalle funzioni dichiarano dati del modulo; dentro una funzione dichiarano dati locali.
Gli array possono contenere BYTE, U16, S16 o U32. <code>LOAD dest array indice</code> legge un elemento;
<code>STORE array indice valore</code> lo scrive. Per leggere o scrivere memoria grezza occorre rispettare l’ABI: non è memoria protetta.</p>
<p>Le operazioni aritmetiche come <code>ADD dest valore</code> modificano la destinazione.
I confronti disponibili sono LT, EQ, NE, NZ; si usano nelle condizioni IF e WHILE.
Non tutti i tipi supportano tutte le combinazioni: i controlli del compilatore segnalano gli usi incompatibili.
Le funzioni dichiarano nome, tipo del risultato e coppie parametro/tipo; devono terminare con RETURN.</p>
{{example 06_EXAMPLES/LIBRARY/DOUBLE.cepr}}
<p>Una chiamata interna con risultato usa <code>CALL destinazione nomeFunzione argomenti</code>;
una funzione VOID usa <code>CALL nomeFunzione argomenti</code>.
Le funzioni interne possono usare parametri su stack; il confine dei comandi shell conserva i limiti del formato modulo:
al massimo due parametri e tipi compatibili con i wrapper SDK. BYTE/S16 vanno esposti come U16 al confine shell/libreria, come segnalato dal compilatore.</p>
<h2 id="io">4. CONSOLE, ENDPOINT, EVENT e STREAM</h2>
<p class="note"><strong>LINK è la sessione dell’OS.</strong> Un modulo gestito usa i suoi servizi e torna al prompt con RETURN.
Non deve costruire header/checksum LINK né aprire e chiudere sessioni. Cambiare vista nel client cambia solo la presentazione.</p>
<table><tr><th>Servizio</th><th>Quando usarlo</th><th>Sessione</th></tr>
<tr><td>CONSOLE</td><td>Testo e input della console.</td><td>Su LINKTERM passa attraverso TERMINAL; resta disponibile nella console RAW.</td></tr>
<tr><td>ENDPOINT</td><td>Payload e risposte filtrate per endpoint/opcode.</td><td>Richiede LINKTERM; ABI 0.8.</td></tr>
<tr><td>EVENT</td><td>Dispatch di input, risposte, DATA e audio in ordine di arrivo.</td><td>Richiede LINKTERM; ABI 0.9.</td></tr>
<tr><td>STREAM</td><td>Flusso RAW esplicito e diagnostica legacy.</td><td>Da LINKTERM: sospensione, RAW, ripresa di LINKTERM al ritorno.</td></tr></table>
<h3>CONSOLE</h3><pre><code>CONSOLE WRITE &quot;Testo senza a capo&quot;
CONSOLE LINE &quot;Testo con a capo&quot;
CONSOLE PRINT COUNT 10
CONSOLE NL
CONSOLE GETC CHAR STATUS
CONSOLE READ BUFFER STATUS</code></pre>
<p>GETC richiede una destinazione BYTE. READ usa la capienza del BYTE ARRAY, gestisce editing/echo e termina con NUL:
stato 0 successo, 1 testo troncato, 2 errore I/O. PRINT stampa un valore numerico nella base indicata; WRITE serve per stringhe.</p>
<h3>ENDPOINT</h3><pre><code>ENDPOINT TRANSMIT ENDPOINT OPCODE BUFFER LENGTH STATUS
ENDPOINT RECEIVE ENDPOINT OPCODE BUFFER CAPACITY RECEIVED STATUS</code></pre>
<p>BUFFER è un BYTE ARRAY; endpoint/opcode/lunghezza sono valori compatibili U16/BYTE.
Il massimo payload è 255 byte e la lunghezza non può superare l’array. RECEIVED e STATUS devono essere destinazioni distinte.
Il servizio ENDPOINT 0.8 esclude SYSTEM, INPUT, TEXT e DATA: per DATA e dispatch di eventi usare EVENT.
RECEIVE filtra per endpoint/opcode e può scartare altri frame: per più categorie di messaggi usare AWAIT.</p>
<p>L’esempio HELLOEP è un invio completo di testo a TERMINAL, senza gestione manuale del framing.</p>
{{example 06_EXAMPLES/START/HELLOEP.cepr}}
<h2 id="events">5. Eventi e input interattivo</h2>
<pre><code>EVENT AWAIT BUFFER CAPACITY ENDPOINT OPCODE LENGTH STATUS
EVENT PUBLISH ENDPOINT OPCODE BUFFER LENGTH STATUS
EVENT INTEREST MASK STATUS</code></pre>
<p>AWAIT attende il prossimo frame consegnabile e restituisce endpoint, opcode, lunghezza e stato in quattro destinazioni distinte.
Un buffer da 255 byte può contenere qualsiasi payload LINK. PUBLISH invia sugli endpoint 3…255, incluso DATA 4;
SYSTEM 0, INPUT 1 e TEXT 2 restano esclusi dall’invio attraverso questo gateway.</p>
<table><tr><th>Stato EVENT</th><th>Azione del programma</th></tr>
<tr><td>0</td><td>Operazione riuscita: esaminare endpoint, opcode e lunghezza prima di interpretare il payload.</td></tr>
<tr><td>1</td><td>Argomento non valido: correggere valori o capienza.</td></tr>
<tr><td>2</td><td>Buffer insufficiente: il frame resta trattenuto; ripetere AWAIT con un buffer abbastanza grande.</td></tr>
<tr><td>4</td><td>Sessione LINK non disponibile.</td></tr>
<tr><td>5 (CONSOLE/EP_RECV)</td><td>Un evento è ancora trattenuto da AWAIT: consumarlo prima di cambiare servizio di ricezione.</td></tr></table>
<p>INTEREST abilita pointer (maschera 1), gamepad (2), entrambi (3), nessuno (0).
La tastiera non richiede sottoscrizione. L’OS disabilita automaticamente l’interesse al ritorno del modulo.
I LAB pointer/gamepad riconoscono Esc e terminano; la vista grafica rimane selezionata, quindi View → TERMINAL mostra il prompt.</p>
<p>AWAIT è bloccante: non introduce un timeout, multitasking o una coda in background.
Il programma deve tornare regolarmente alla ricezione e rispettare crediti e protocolli dei servizi.
DATA richiede gestione di oggetto, offset, CRC e risposte; AUDIO PCM richiede crediti.
Usare i LAB come esempi di gateway. La nuova libreria DATATX e DATADEMO offrono il percorso DATA di alto livello, confermato dall’utente il 28 ottobre 2026. Le evidenze dettagliate restano quelle della RC1.</p>
<p>CONSOLE ed EVENT possono coesistere, ma le ricezioni devono essere coordinate: non ignorare un evento trattenuto per chiamare un altro lettore.
I LAB audio inviano STOP/STOP_ALL/RESET_SYNTH prima del ritorno. Gli stati di visualizzazione TERMINAL, VECTOR e RASTER restano indipendenti e persistono.</p>
<h3>STREAM e compatibilità</h3>
<pre><code>STREAM SEND BUFFER COUNT STATUS
STREAM RECV BUFFER COUNT RECEIVED STATUS</code></pre>
<p>STREAM usa byte trasparenti: non traduce CR/LF, non interpreta NUL e non effettua editing.
Il compilatore rifiuta un modulo che richieda contemporaneamente STREAM ed ENDPOINT/EVENT.
La scelta del percorso deriva dalle feature del modulo, non dal suo nome.</p>
<p>STREAMTEST invia sette byte e attende quattro byte. Avviato da LINKTERM sospende la sessione gestita;
scrivi <code>abc</code> nel campo RAW del client e premi SEND una volta: il CR aggiunto dal client è il quarto byte.
Al ritorno l’OS riprende LINKTERM. Senza input il programma continua ad attendere.</p>
<h2 id="libraries">6. Creare e importare librerie</h2>
<p>Un progetto LIBRARY espone funzioni con PUBLIC e genera un pacchetto .cpl.json, senza BIN o PASTE eseguibile.
Il progetto di esempio DOUBLE è:</p>{{example 06_EXAMPLES/LIBRARY/DOUBLE.project}}
<p>Compila, esporta la libreria, quindi importala nel progetto USEDOUBLE. Il catalogo carica già la dipendenza per questo esempio.</p>
{{example 06_EXAMPLES/LIBRARY/USEDOUBLE.project}}{{example 06_EXAMPLES/LIBRARY/USEDOUBLE.cepr}}
<p>USE accetta il major o una versione completa secondo il risolutore SDK. Non sono ammessi operatori di intervallo arbitrari.
Sono supportate più versioni di una libreria, ma non due pacchetti con lo stesso nome e versione.
Il namespace esplicito evita ambiguità tra operazioni importate.
La DS 1.1.0 è conservata in <code>09_LIBRARIES</code>: estrai l’archivio per trovare sorgenti, .project, .cpl.json e manuali originali.</p>
<h3>La libreria VECTOR</h3>
<p>Nell’elenco degli esempi scegli <strong>VECDEMO</strong> per compilare il programma
con la libreria già importata, oppure <strong>VECTOR · libreria</strong> per lavorare
sul sorgente della libreria. In un nuovo progetto aggiungi <code>USE VECTOR 0</code>
e importa <a href="../09_LIBRARIES/VECTOR_v0.1.0_RC1/VECTOR.cpl.json">VECTOR.cpl.json</a>.</p>
<table><tr><th>Operazione</th><th>Uso</th></tr>
<tr><td><code>VECTOR QUERY ST</code></td><td>Legge le capabilities durante l’inizializzazione.</td></tr>
<tr><td><code>VECTOR CLEAR ST 0x000000</code></td><td>Imposta lo sfondo RGB e cancella la scena; fuori da BEGIN/END.</td></tr>
<tr><td><code>VECTOR BEGIN ST</code> / <code>VECTOR END ST</code></td><td>Delimitano una scena completa.</td></tr>
<tr><td><code>VECTOR COLOR ST 0x00FFFF</code></td><td>Colore nella forma U32 0xRRGGBB.</td></tr>
<tr><td><code>VECTOR MOVE ST X Y</code> / <code>VECTOR LINE ST X Y</code></td><td>Coordinate U16 normalizzate da 0 a 65535.</td></tr></table>
<p>ST deve essere controllato dopo ogni chiamata. Lo stato zero di un invio è il
successo del gateway OS; gli errori del ricevitore arrivano come eventi SYSTEM/ERROR.
Il programma usa la stessa sessione LINKTERM e torna al prompt con RETURN.
QUERY è una lettura sincrona: nelle applicazioni con più sorgenti di eventi va
coordinata con il dispatcher del programma. La libreria non apre sessioni.</p>
<p><a href="../09_LIBRARIES/VECTOR_v0.1.0_RC1/README.md">API completa e limiti</a> ·
<a href="../09_LIBRARIES/VECTOR_v0.1.0_RC1/READY/VECDEMO_PASTE.txt">PASTE pronto</a> ·
<a href="../09_LIBRARIES/VECTOR_v0.1.0_RC1/READY/VECDEMO.cepr-workspace.json">Lavoro completo per l’editor</a>.</p>
<p>Le 15 librerie DS e le 24 librerie della Games Suite furono verificate con
la toolchain storica 0.17.2 (non un nuovo test con 0.17.7): 36 hanno una coppia sorgente CePr/progetto ricompilabile; FOUR,
REVERSI e REVERSIAI conservano il sorgente assembly nel CPL. I dettagli e il
perimetro delle prove sono in <a href="../09_LIBRARIES/COMPATIBILITY.md">Compatibilità delle librerie</a>.</p>
<h3>La libreria RASTER</h3>
<p>Seleziona <strong>RASDEMO</strong> nell’editor per compilare il programma con la libreria già inclusa.
Per un nuovo progetto usa <code>USE RASTER 0</code> e importa
<a href="../09_LIBRARIES/RASTER_v0.1.0_RC1/RASTER.cpl.json">RASTER.cpl.json</a>.</p>
<table><tr><th>Chiamata</th><th>Uso</th></tr>
<tr><td><code>RASTER QUERY ST</code></td><td>Obbligatoria a ogni avvio/nuova sessione: legge e valida dimensioni e formati.</td></tr>
<tr><td><code>RASTER WIDTH W</code>, <code>HEIGHT H</code>, <code>FORMATS F</code></td><td>Dimensioni in pixel e maschera RGB332/RGB565/RGB888; zero dopo QUERY fallita.</td></tr>
<tr><td><code>RASTER CLEAR ST RGB</code></td><td>Sfondo RGB U32 nella forma 0xRRGGBB.</td></tr>
<tr><td><code>RASTER PLOT ST X Y RGB</code></td><td>Un pixel alle coordinate U16.</td></tr>
<tr><td><code>RASTER SPAN ST X Y N RGB</code></td><td>N pixel orizzontali, senza clipping.</td></tr>
<tr><td><code>RASTER PIXELS ST POINTS N RGB BYTES</code></td><td>1…62 coppie X,Y U16 nello stesso frame; BYTES è la capacità leggibile.</td></tr>
<tr><td><code>RASTER BLIT ST RECT FORMAT PIXELS BYTES</code></td><td>RECT contiene quattro U16: X,Y,W,H. Formati 1 RGB332, 2 RGB565_LE, 3 RGB888. BYTES è la quantità esatta di dati.</td></tr></table>
<p>RASTER lavora in pixel e aggiorna immediatamente l’immagine, senza BEGIN/END o PRESENT.
QUERY non assume 640×480: i limiti dipendono dal ricevitore. Il demo richiede almeno 321×241 e RGB332.
Ogni comando viene validato prima dell’invio; somme e prodotti sono controllati senza wrap U16.
La libreria non suddivide automaticamente immagini o liste lunghe. Il chiamante garantisce buffer validi.</p>
<p>Come per VECTOR, controlla ST e coordina QUERY con la gestione degli eventi.
RETURN riporta al terminale senza chiudere LINK. Cambiare vista non cancella il raster.</p>
<p><a href="../09_LIBRARIES/RASTER_v0.1.0_RC1/README.md">API RASTER completa e stati</a> ·
<a href="../09_LIBRARIES/RASTER_v0.1.0_RC1/READY/RASDEMO_PASTE.txt">PASTE pronto</a> ·
<a href="../09_LIBRARIES/RASTER_v0.1.0_RC1/READY/RASDEMO.cepr-workspace.json">Lavoro completo</a>.</p>
<h3>La libreria TERMINAL</h3>
<p>Scegli <strong>TERMDEMO</strong> per aprire il programma con la libreria inclusa.
Per un nuovo progetto usa <code>USE TERMINAL 0</code> e importa
<a href="../09_LIBRARIES/TERMINAL_v0.1.0_RC1/TERMINAL.cpl.json">TERMINAL.cpl.json</a>.
Richiede Language 0.17.2 o successivo per la corretta gestione delle stringhe parametro.</p>
<table><tr><th>Chiamata</th><th>Uso</th></tr>
<tr><td><code>TERMINAL FORGET</code><br><code>TERMINAL QUERY ST</code></td><td>A ogni avvio/nuova sessione invalida la cache, poi legge e valida le capabilities. Controlla ST prima di proseguire.</td></tr>
<tr><td><code>COLUMNS C</code>, <code>ROWS R</code>, <code>COLORMODEL M</code>, <code>COLORCOUNT N</code>, <code>PALETTE P</code>, <code>ACTIVE A</code>, <code>CHARSETS N</code></td><td>Getter nel namespace TERMINAL: non inviano frame; zero senza cache valida.</td></tr>
<tr><td><code>TERMINAL DESCRIBE ST INDEX OUT BYTES</code></td><td>Indice da zero; scrive cinque U16: id, larghezza, altezza, numero di codici, formato. OUT deve avere almeno 10 byte scrivibili.</td></tr>
<tr><td><code>TERMINAL CLEAR ST</code> / <code>CLEARLINE ST</code></td><td>Cancella schermo/riga senza cambiare cursore, colori o charset.</td></tr>
<tr><td><code>TERMINAL CURSOR ST ROW COLUMN</code><br><code>UP ST N</code>, <code>DOWN ST N</code>, <code>LEFT ST N</code>, <code>RIGHT ST N</code></td><td>Coordinate in celle da zero, riga prima di colonna. Il ricevitore applica il clamp. Gli spostamenti non fanno wrap o scroll.</td></tr>
<tr><td><code>TERMINAL VISIBLE ST 1</code><br><code>TERMINAL COLORS ST FG BG</code></td><td>Visibilità 0/1; colori negli indici annunciati oppure 0xFFFF per il default.</td></tr>
<tr><td><code>TERMINAL TEXT ST "Ciao!"</code><br><code>TERMINAL UTF8 ST BUFFER BYTES</code></td><td>STR valido terminato da NUL oppure buffer U32 con lunghezza esplicita. Massimo 255 byte, UTF-8 completo; solo LF tra i controlli.</td></tr>
<tr><td><code>TERMINAL CHARSET ST ID</code><br><code>TERMINAL NATIVE ST BUFFER BYTES</code></td><td>Seleziona un charset annunciato, quindi invia codici nativi a 8 bit. Nessuna interpretazione come controlli.</td></tr>
<tr><td><code>TERMINAL GLYPHS ST ID START COUNT BUFFER BYTES</code></td><td>Bitmap MONO_ROW8; BYTES esatto = COUNT × altezza, massimo 251. Per glifi 8×8: al massimo 31 in un frame. Bit bassi inutilizzati a zero.</td></tr></table>
<p>QUERY non assume 80×60. Una risposta non valida conserva l’ultima cache valida, come prescrive il profilo TERMINAL;
FORGET la invalida esplicitamente e non modifica lo schermo. Le operazioni richiedono una QUERY valida.
Non riutilizzare una cache attraverso una disconnessione. La libreria è sincrona, senza timeout proprio né ricezione in background:
coordina QUERY con EVENT/ENDPOINT e non lasciarvi un evento trattenuto.</p>
<p>ST=0 conferma il gateway OS, non un ACK di applicazione del ricevitore. Gli stati 256…265 descrivono errori locali;
la <a href="../09_LIBRARIES/TERMINAL_v0.1.0_RC1/README.md">API completa</a> riporta tutti i codici e i contratti dei buffer.
Nessuna chiamata apre o chiude LINK. RETURN lascia il prompt in LINKTERM; la vista del client è indipendente.</p>
<p>TERMDEMO richiede almeno 32×17, palette CEPR_BASIC_16 e charset USER. Cancella esplicitamente lo schermo,
mostra tre righe e tre glifi, ripristina i colori predefiniti e il charset annunciato all’avvio, rende visibile il cursore e stampa TERMDEMO OK.
Non ricostruisce il precedente contenuto dello schermo né la precedente posizione del cursore.</p>
<p><a href="../09_LIBRARIES/TERMINAL_v0.1.0_RC1/READY/TERMDEMO_PASTE.txt">PASTE pronto</a> ·
<a href="../09_LIBRARIES/TERMINAL_v0.1.0_RC1/READY/TERMDEMO.cepr-workspace.json">Lavoro completo</a>.</p>
<h3>La libreria INPUT</h3>
<p class="note"><strong>Il collaudo PCM originale utilizzava il Client 0.6.3 STABLE. La Unified Suite include il Browser corrente in 06_WEB/CURRENT_BROWSER.</strong>
La correzione RC1 confermata dall’utente invia KEY_DOWN/KEY_UP e spazio fisico.
Il client 0.6.0 della precedente Complete non è sufficiente per INPUTDEMO.
Chiudi il vecchio bridge Python prima di avviare la nuova suite: chiudere la pagina non arresta il server.</p>
<p>Scegli <strong>INPUTDEMO</strong> per aprire il programma con INPUT e VECTOR già importate.
In un nuovo progetto usa <code>USE INPUT 0</code> e importa
<a href="../09_LIBRARIES/INPUT_v0.1.0_RC1/INPUT.cpl.json">INPUT.cpl.json</a>.
Il modulo richiede ABI 0.9 e LINKTERM.</p>
<p><strong>Il programma mantiene un solo ciclo EVENT AWAIT.</strong> INPUT interpreta il payload che le passi;
non riceve frame, non filtra gli altri endpoint e non apre sessioni. La demo invia la richiesta di capabilities
VECTOR con EVENT PUBLISH e riceve la risposta nello stesso dispatcher. In questo caso non usa VECTOR QUERY,
che effettua una ricezione filtrata. Gli eventi DATA/audio non usati dalla demo vengono contati esplicitamente:
un’applicazione che li usa deve assegnarli ai propri gestori.</p>
<table><tr><th>Chiamata</th><th>Uso</th></tr>
<tr><td><code>INPUT RESET</code></td><td>A ogni RUN/nuova sessione azzera lo stato locale. Non invia frame.</td></tr>
<tr><td><code>INPUT INTEREST ST MASK</code></td><td>1 puntatore, 2 gamepad, 3 entrambi, 0 nessuno. Tastiera e testo non richiedono interesse. Nessun ACK.</td></tr>
<tr><td><code>INPUT DECODE ST EP OP BUFFER LENGTH</code></td><td>Valida un evento ricevuto dal chiamante; BUFFER è U32, LENGTH esplicita fino a 255 byte.</td></tr>
<tr><td><code>KIND K</code>, <code>KEY K</code>, <code>KEYCHANGE C</code>, <code>HELD N</code>, <code>DOWN D CODE</code></td><td>Getter INPUT: ultimo evento e stato dei tasti. Codici U16 completi; massimo 64 tasti simultanei. KEYCHANGE evita di ripetere un’azione su DOWN duplicati.</td></tr>
<tr><td><code>POSITIONED P</code>, <code>X X</code>, <code>Y Y</code>, <code>DX D</code>, <code>DY D</code>, <code>BUTTONS B</code></td><td>Posizione assoluta, delta dell’ultimo evento e pulsanti indipendenti. Delta S16 restituiti come bit U16; nessun accumulo implicito.</td></tr>
<tr><td><code>LAYOUT L</code>, <code>AXES N</code>, <code>BUTTONCOUNT N</code>, <code>MASK M</code></td><td>Forma del gamepad e maschera U32. NEUTRAL mantiene la forma e azzera assi, valori e pulsanti.</td></tr>
<tr><td><code>AXIS V INDEX</code>, <code>AXISNORM V INDEX</code>, <code>VALUE V INDEX</code>, <code>PRESSED V INDEX</code></td><td>Asse S16 come bit U16, asse normalizzato 0…65535, valore analogico, stato digitale. Indici da zero.</td></tr>
<tr><td><code>TEXTLEN N</code><br><code>INPUT TEXTCOPY ST OUT CAPACITY</code></td><td>Copia esatta del TEXT appena decodificato, senza terminatore NUL aggiunto. OUT è un indirizzo U32 scrivibile.</td></tr></table>
<p>ST=0 indica successo; 256 è un evento non gestito, 257 lunghezza/capienza, 258 UTF-8 malformato,
259 stato gamepad malformato, 260 puntatore nullo, 261 più di 64 tasti premuti, 262 copia senza ultimo evento TEXT.
Ogni DECODE azzera KIND/KEY/KEYCHANGE/DX/DY/TEXTLEN; gli stati persistenti cambiano solo per eventi validi.
Il buffer ricevuto resta invariato e il testo viene copiato internamente fino al prossimo DECODE o RESET.</p>
<p>TEXT in ingresso ammette NUL e tutti i controlli Unicode validi: non è una stringa STR e non va inviato
indiscriminatamente a TERMINAL UTF8, che ammette soltanto LF fra i controlli. Tastiera, puntatore e gamepad restano indipendenti.
RESET non disabilita l’interesse: alla fine usare INTEREST 0; l’OS effettua anche la pulizia automatica al ritorno.</p>
<p>INPUTDEMO RUN apre la vista VECTOR tramite l’interesse input del client attuale. Clicca la superficie per dare focus:
frecce muovono di un passo per pressione, mouse e rotella muovono la linea, spazio/pulsante primario cambia colore.
Un gamepad, se presente, usa i primi due assi. Esc termina: scegli View → TERMINAL e verifica INPUTDEMO OK e il prompt.
La demo cancella la scena VECTOR all’avvio; non cancella il terminale e non rimette il sistema in RAW.</p>
<p><a href="../09_LIBRARIES/INPUT_v0.1.0_RC1/README.md">API INPUT completa e contratti</a> ·
<a href="../09_LIBRARIES/INPUT_v0.1.0_RC1/READY/INPUTDEMO_PASTE.txt">PASTE pronto</a> ·
<a href="../09_LIBRARIES/INPUT_v0.1.0_RC1/READY/INPUTDEMO.cepr-workspace.json">Lavoro completo</a>.</p>
<h3 id="datatx">La libreria DATATX: oggetti DATA al browser</h3>
<p>Il nome <code>DATA</code> è già integrato nel linguaggio per VAR/ARRAY/SET.
Per trasmettere oggetti sull’endpoint DATA usa <code>USE DATATX 0</code> e importa
<a href="../09_LIBRARIES/DATATX_v0.1.0_RC1/DATATX.cpl.json">DATATX.cpl.json</a>.
L’editor corrente conserva DATATX e DATADEMO; la loro accettazione riguarda la baseline 1.12.0.</p>
<p><strong>Un solo EVENT AWAIT rimane nel programma.</strong> DATATX prepara gli invii e interpreta
STATUS tramite DECODE. Non riceve, non usa RAW e non possiede la sessione LINK.
Conserva o rigenera gli stessi byte immutabili per poter ripartire da un offset richiesto.</p>
<table><tr><th>Passaggio</th><th>Azione</th></tr>
<tr><td>Preparazione</td><td>RESET; CRCRESET/CRCUPDATE/CRC sull’intero oggetto; ID U16 non zero.</td></tr>
<tr><td>Apertura</td><td>BEGIN ST ID TOTAL CRC32. Attendi READY con AWAIT → DECODE.</td></tr>
<tr><td>Invio</td><td>STATE 2: CHUNK ST SOURCE LENGTH, 1…249 byte, da OFFSET. Nessun ACK per blocco.</td></tr>
<tr><td>Conclusione</td><td>COMMIT, poi attesa STATUS: COMPLETE è STATE 4; errore peer è STATE 5.</td></tr>
<tr><td>Ripresa</td><td>RESUME riporta STATE 2 e aggiorna OFFSET; reinvia gli stessi byte e COMMIT.</td></tr>
<tr><td>Uscita</td><td>ABORT su annullamento/errore locale, RETURN al prompt LINKTERM. CLOSE resta dell’OS.</td></tr></table>
<p>Ogni ST diverso da zero richiede gestione esplicita; 256 significa evento estraneo/non gestito.
Un DECODE riuscito può riportare un errore del peer: controlla STATE e REMOTE. RESET è solo locale,
quindi prima di abbandonare una transazione attiva invia ABORT. La libreria non introduce timeout.</p>
<ol><li>Seleziona DATADEMO, compila e carica il PASTE nel Browser Client corrente.</li>
<li>In LINKTERM, vista TERMINAL, esegui <code>DATADEMO RUN</code>: attesi DATADEMO OK e lo stesso prompt.</li>
<li>Premi <strong>Scarica DATA · 1024 byte</strong>; apri <a href="../09_LIBRARIES/DATATX_v0.1.0_RC1/CHECK_DATA.html">Verifica download</a> e scegli il file ricevuto.</li>
<li>Attesi VERIFICA OK e CRC32 <code>32289109</code>. Esegui ECHO OK e ripeti RUN/download.</li></ol>
<p>COMPLETE conferma ricezione in memoria, non il salvataggio su disco. Il client corrente ammette
un oggetto alla volta, massimo 1 MiB, e conserva l’ultimo download. La demo invia 1024 byte in
blocchi da 160 e consente 16 RESUME; Esc è elaborato alla successiva attesa. Senza risposta resta
in attesa annullabile. Questa versione trasmette Tang → browser; non aggiunge un ricevitore CePr.</p>
<p><a href="../09_LIBRARIES/DATATX_v0.1.0_RC1/README.md">API completa, stati e limiti</a> ·
<a href="../09_LIBRARIES/DATATX_v0.1.0_RC1/READY/DATADEMO_PASTE.txt">PASTE pronto</a> ·
<a href="../09_LIBRARIES/DATATX_v0.1.0_RC1/READY/DATADEMO.cepr-workspace.json">Lavoro completo</a> ·
<a href="../08_RELEASE_VALIDATION/USER_SMOKE.md">Procedura di prova Tang</a>.</p>
<p>La baseline 1.12.0 STABLE registra la conferma «Funziona» del 28 ottobre 2026.
Gli artefatti restano quelli della RC1; trasporto e singoli casi non sono specificati.
<a href="../90_DOCUMENTATION/INDEX.md">Indice dei documenti storici</a> (il rapporto originale non è incluso nella Unified).</p>
<h3 id="sound">La libreria SOUND: oscillatori e stato delle voci</h3>
<p>SOUND e SOUNDDEMO, introdotti con l’editor 1.6.0 RC1, sono conservati nella versione accettata.
Importa <a href="../09_LIBRARIES/SOUND_v0.1.0_RC1/SOUND.cpl.json">SOUND.cpl.json</a> e usa <code>USE SOUND 0</code>.</p>
<p>Il programma mantiene un solo EVENT AWAIT. SOUND REQUEST invia la richiesta di capacità;
SOUND DECODE interpreta soltanto le risposte 7/33 e 7/35 ricevute dal chiamante. Nessuna lettura
nascosta o cambio di sessione. PCM e SYNTH condividono l’endpoint AUDIO 7 ma usano altri opcode.</p>
<table><tr><th>Operazione</th><th>Contratto</th></tr>
<tr><td>RESET / REQUEST ST</td><td>RESET è locale; REQUEST invia e ritorna. AWAIT → DECODE con KIND=1 rende disponibili le capacità.</td></tr>
<tr><td>PLAY ST ID WAVE FREQ VOLUME DURATION</td><td>Voce e onda annunciate, frequenza U32 in mHz (440000 = 440 Hz), volume 0…255, durata ms. Zero = continuo.</td></tr>
<tr><td>DECODE / KIND / VOICE / EVENT / STATUS</td><td>KIND=2 identifica STATUS. EVENT 0 rifiutato, 1 avviato, 2 terminato, 3 fermato; gli errori peer sono STATUS nonzero.</td></tr>
<tr><td>STOP ST ID / STOPALL ST</td><td>Inviano senza attendere; STOPALL riguarda solo SOUND e non ha ACK aggregato.</td></tr>
<tr><td>STATE V ID</td><td>Ultima osservazione: 0 sconosciuto, 1 avviato, 2 terminato, 3 fermato. Non è una misura istantanea del browser.</td></tr></table>
<p>ST=0 di un invio conferma il gateway, non l’esecuzione remota. Un DECODE valido può riportare
un rifiuto peer. Gli eventi estranei danno 256 e vanno instradati dall’applicazione. RESET non
spegne suoni: prima del RETURN usare STOP/STOPALL per le voci di propria competenza.</p>
<ol><li>Seleziona SOUNDDEMO, compila e carica il PASTE nel Browser Client corrente, in LINKTERM.</li>
<li>Premi <strong>ABILITA AUDIO</strong>, poi <code>SOUNDDEMO RUN</code>. Attesi quattro toni, SOUNDDEMO OK e stesso prompt.</li>
<li>Esegui ECHO OK e ripeti RUN. Poi <code>SOUNDDEMO HOLD</code>: il tono continua fino a <strong>Esc</strong>.</li>
<li>Esc deve produrre silenzio, SOUNDDEMO CANCELLED e prompt LINKTERM. HOLD non termina automaticamente.</li></ol>
<p>SOUNDDEMO 0.1.1 usa volume 64 per RUN e 192 per HOLD, voce 0 e STOPALL all’inizio/fine.
HOLD mostra VOLUME 192: ricarica il nuovo PASTE per applicare la correzione.
Il guadagno SOUND del client è volume / 255 × 0.2; HOLD passa da circa 0.0502
a 0.1506. Il volume percepito dipende anche dal sistema e dai diffusori. Il client annuncia 8 voci, quattro onde,
20…20000 Hz e durata massima 60000 ms. L’audio non abilitato produce REJECTED/status 2 nel client
corrente. La demo lo segnala e pulisce le voci; abilita l’audio e riprova.</p>
<p>La libreria non introduce timeout. Se manca una risposta, Esc resta disponibile nella demo.
La RC2 ha verifiche ISA/ricevitore con Web Audio simulato. L’utente ha segnalato
HOLD poco udibile nella RC1 e poi confermato il funzionamento della RC2 il
28 ottobre 2026: «allora confermiamo che funziona». Il livello indicato di
circa 15% è coerente con il guadagno 192/255 × 0.2. La STABLE conserva gli
stessi componenti e risultati; non aggiunge prove funzionali indipendenti.
<a href="../90_DOCUMENTATION/INDEX.md">Indice dei documenti storici</a> (il rapporto originale non è incluso nella Unified). Questa evidenza non equivale a un nuovo collaudo della Unified 2.6.0.</p>
<p><a href="../09_LIBRARIES/SOUND_v0.1.0_RC1/README.md">API SOUND completa e limiti</a> ·
<a href="../09_LIBRARIES/SOUND_v0.1.0_RC1/READY/SOUNDDEMO_PASTE.txt">PASTE pronto</a> ·
<a href="../09_LIBRARIES/SOUND_v0.1.0_RC1/READY/SOUNDDEMO.cepr-workspace.json">Lavoro completo</a> ·
<a href="../08_RELEASE_VALIDATION/USER_SMOKE.md">Procedura di prova corrente (SYNTH)</a>.</p>
<h3 id="synth">La libreria SYNTH: ADSR, stereo e note</h3>
<p>SYNTH/SYNTHDEMO, introdotti con l’editor 1.7.0 RC1, restano nella versione accettata.
Importa <a href="../09_LIBRARIES/SYNTH_v0.1.0_RC1/SYNTH.cpl.json">SYNTH.cpl.json</a> e usa <code>USE SYNTH 0</code>.
Il programma conserva un solo EVENT AWAIT; SYNTH DECODE interpreta CAP 7/49 e STATUS 7/54.</p>
<table><tr><th>Operazione</th><th>Flusso</th></tr>
<tr><td>RESET / REQUEST ST</td><td>Azzera solo lo stato locale; richiedi capacità e controlla sorgenti, feature e limiti.</td></tr>
<tr><td>ENVELOPE ST ENV A D S R</td><td>Prepara 8 byte: A/D/R in ms, S 0…255. Usa ARRAY ENV U16 4 0.</td></tr>
<tr><td>CONFIG ST ID SOURCE ENV PAN</td><td>Configura una voce inattiva; attendi CONFIGURED. PAN con segno in U16: −64 = 0xFFC0.</td></tr>
<tr><td>NOTEON ST ID FREQ VELOCITY</td><td>Avvia la nota; attendi STARTED/SUSTAIN. FREQ in mHz, zero per rumore; velocity 0…255.</td></tr>
<tr><td>BEND ST ID CENTS RAMP</td><td>Cents con segno in U16 (−700 = 0xFD44), rampa in ms; BEND_DONE conferma la fine.</td></tr>
<tr><td>NOTEOFF ST ID</td><td>RELEASED, poi ENDED; la configurazione rimane riutilizzabile.</td></tr>
<tr><td>STOPALL ST</td><td>RESET_SYNTH: arresto immediato e cancellazione configurazioni SYNTH, zero o più STOPPED, nessun ACK aggregato.</td></tr></table>
<p>ST=0 di invio conferma il gateway OS. STATE è l’ultimo evento positivo osservato, non una prova di attività
né un correlatore di richieste. Errori DECODE preservano lo stato; i rifiuti peer conservano l’osservazione precedente.
SOUND, PCM e SYNTH sono servizi distinti; STOPALL SYNTH controlla soltanto la propria famiglia.</p>
<ol><li>Carica il PASTE di SYNTHDEMO in LINKTERM e premi <strong>ABILITA AUDIO</strong>.</li>
<li><code>SYNTHDEMO RUN</code>: accordo stereo, bend, rilascio e breve rumore; poi SYNTHDEMO OK e stesso prompt.</li>
<li>Esegui ECHO OK e ripeti RUN. <code>SYNTHDEMO HOLD</code>: seno 440 Hz, banner VELOCITY 224, fino a Esc.</li>
<li>Esc deve produrre silenzio, SYNTHDEMO CANCELLED e stesso prompt. Prova RUN anche dopo HOLD.</li></ol>
<p>HOLD usa guadagno digitale 224/255 × 0.18 ≈ 0.1581; non è una misura del volume percepito.
La demo possiede un solo AWAIT, ferma tutte le voci SYNTH all’inizio/fine e conserva LINKTERM con RETURN.
Se il peer tace, Esc annulla; nessun timeout automatico. CLOSE resta gestito dall’OS.</p>
<p class="note">SYNTHDEMO confermata dall’utente il 28 ottobre 2026: funzionamento riuscito,
HOLD a volume basso, coerente con il guadagno 224/255 × 0.18. La STABLE conserva
gli stessi componenti e risultati RC1 (ISA, UART/TCP e Web Audio simulati).
Non sono dichiarate nuove prove funzionali indipendenti.
<a href="../90_DOCUMENTATION/INDEX.md">Indice dei documenti storici</a> (il rapporto originale non è incluso nella Unified). Questa evidenza non equivale a un nuovo collaudo della Unified 2.6.0.</p>
<p><a href="../09_LIBRARIES/SYNTH_v0.1.0_RC1/README.md">API SYNTH, codici e limiti</a> ·
<a href="../09_LIBRARIES/SYNTH_v0.1.0_RC1/READY/SYNTHDEMO_PASTE.txt">PASTE pronto</a> ·
<a href="../09_LIBRARIES/SYNTH_v0.1.0_RC1/READY/SYNTHDEMO.cepr-workspace.json">Workspace completo</a> ·
<a href="../08_RELEASE_VALIDATION/USER_SMOKE.md">Procedura di prova corrente (PCM)</a></p>
<h3 id="pcm">La libreria PCM: campioni e crediti</h3>
<p>L’editor 1.8.0 RC2 aggiunge PCM/PCMDEMO: catalogo di 30 voci, 21 moduli e 9 librerie.
Importa <a href="../09_LIBRARIES/PCM_v0.1.0_RC1/PCM.cpl.json">PCM.cpl.json</a> e usa <code>USE PCM 0</code>.
Il programma mantiene un solo EVENT AWAIT; PCM DECODE interpreta CAP, CONFIG_STATUS e CREDIT.</p>
<table><tr><th>Operazione</th><th>Flusso</th></tr>
<tr><td>RESET / REQUEST ST</td><td>Azzera lo stato locale e richiede capacità U8 mono. RESET non ferma il suono.</td></tr>
<tr><td>CONFIG ST RATE BUFFER</td><td>Frequenza di campionamento in Hz, finestra in byte. Attendi CONFIG_STATUS positivo e poi grant iniziale completo.</td></tr>
<tr><td>SEND ST SOURCE LENGTH CAPACITY</td><td>Invia campioni entro BLOCKMAX, CAPACITY e CREDIT; scala i crediti solo dopo invio riuscito.</td></tr>
<tr><td>START ST</td><td>Avvia i blocchi precaricati e quelli successivi. START non ha ACK PCM.</td></tr>
<tr><td>CREDIT / OUTSTANDING / DRAINED</td><td>Misurano spazio disponibile, byte pendenti e fine dei dati riaccreditati. CREDIT torna quando il worklet consuma tutti i campioni del blocco; non misura il momento fisico di uscita dagli altoparlanti.</td></tr>
<tr><td>STOP ST / FLUSH ST</td><td>Arrestano PCM; nella libreria richiedono una nuova CONFIG prima del riutilizzo. SOUND e SYNTH restano separati.</td></tr></table>
<p>U8 mono: un byte per campione, zero nominale 128. La sequenza U16 aumenta per blocco e torna a zero dopo 65535.
Il credito conta soltanto i campioni; nessun header LINK o sequenza. La finestra satura senza overflow.
La configurazione positiva e il primo credito sono due eventi distinti; prima del grant non si inviano dati.</p>
<p>Il wire non identifica le generazioni dei crediti: un solo produttore, risposte in ordine e nuova negoziazione
dopo STOP/FLUSH. Non ci sono letture, retry o timeout nascosti. Una frequenza accettata non garantisce il throughput del trasporto.</p>
<ol><li>Carica PCMDEMO in LINKTERM, vista TERMINAL, e premi <strong>ABILITA AUDIO</strong>.</li>
<li><code>PCMDEMO RUN</code>: tre toni a 250, 500 e 750 Hz, 1,8 s complessivi di campioni; poi PCMDEMO OK e stesso prompt.</li>
<li>Esegui ECHO OK, ripeti RUN e interrompi con Esc: silenzio, PCMDEMO CANCELLED e stesso prompt.</li>
<li>Con tutti i PASTE caricati, esegui SOUNDDEMO RUN → SYNTHDEMO RUN → PCMDEMO RUN → SYNTHDEMO RUN → SOUNDDEMO RUN,
attendendo il prompt fra i comandi. Controlla la continuità del suono e l’assenza di residui.</li></ol>
<p>PCMDEMO usa 8000 campioni/s, finestra 3840 e 60 blocchi da 240 byte; precarica sedici blocchi (480 ms) e attende
la restituzione degli ultimi crediti prima di terminare. I campioni sono 96…160, ampiezza digitale di picco 0,25.</p>
<p class="note">La precedente Development 1.15.1 RC1 includeva il client 0.6.3 STABLE con PCM continuo (evidenza storica).
L’utente ha confermato sulla RC3: «funziona, sia con uart che ethernet».
Il motore, PCMDEMO 0.1.1 e tutte le 30 build restano identici alla versione collaudata.
Il rendering numerico e i test funzionali restano le evidenze RC3; AudioContext,
porte, clock e trasporti dei test automatici sono simulati. Il collaudo fisico
è riferito dall’utente. Interpolazione lineare, non filtro hi-fi; underruns=0
non misura direttamente la qualità dell’uscita audio.
<a href="../08_RELEASE_VALIDATION/ACCEPTANCE/USER_ACCEPTANCE_PCM_2026-10-30.md">Accettazione e perimetro</a>. Questa evidenza non equivale a un nuovo collaudo della Unified 2.6.0.</p>
<p><a href="../09_LIBRARIES/PCM_v0.1.0_RC1/README.md">API PCM completa, stati e limiti</a> ·
<a href="../09_LIBRARIES/PCM_v0.1.0_RC1/READY/PCMDEMO_PASTE.txt">PASTE pronto</a> ·
<a href="../09_LIBRARIES/PCM_v0.1.0_RC1/READY/PCMDEMO.cepr-workspace.json">Workspace completo</a> ·
<a href="../08_RELEASE_VALIDATION/USER_SMOKE.md">Procedura di prova PCM</a></p>
<h2 id="cli">7. Compilazione da riga di comando</h2>
<p>Serve Node.js. Non occorrono pacchetti npm per compilare. Dalla radice della Unified Suite:</p>
<pre><code>node 02_TOOLCHAIN/compile_cepr.js 06_EXAMPLES/START/HELLO.project 06_EXAMPLES/START/HELLO.cepr output/HELLO
node 02_TOOLCHAIN/compile_cepr.js 06_EXAMPLES/LIBRARY/DOUBLE.project 06_EXAMPLES/LIBRARY/DOUBLE.cepr output/DOUBLELIB
node 02_TOOLCHAIN/compile_cepr.js 06_EXAMPLES/LIBRARY/USEDOUBLE.project 06_EXAMPLES/LIBRARY/USEDOUBLE.cepr output/USEDOUBLE output/DOUBLELIB.cpl.json</code></pre>
<p>Il comando emette ASM e progetto SDK. Per i moduli genera BIN con PASTE per CPM5 o istruzioni di caricamento per CPM6. Per le librerie genera il pacchetto .cpl.json.
I pacchetti aggiuntivi seguono il prefisso di output. La CLI per soli moduli è mantenuta con il riferimento allo stesso core 0.17.7 in
<code>02_TOOLCHAIN/CORE/compile_module.js</code>.</p>
<p>Per controllare checksum e provenienza esegui <code>python VERIFY.py</code>. Per ricostruire i moduli esegui <code>python REBUILD_CRM.py</code>. Per confrontare DEV e CLI esegui <code>node 08_RELEASE_VALIDATION/compare.js</code>.</p>
<h2 id="reference">8. Indice delle operazioni e riferimenti</h2>
<p>Questo indice viene generato dal registro delle operazioni integrate nel compilatore.
Le librerie importate, come VECTOR, RASTER, TERMINAL, INPUT, DATATX, SOUND, SYNTH e PCM, aggiungono le proprie funzioni tramite USE;
le librerie preparano i payload per il programma chiamante.</p>
<table><tr><th>Namespace</th><th>Operazioni disponibili</th></tr>{{rows}}</table>
<ul><li><a href="ABI_REFERENCE/CePrUgna_OS_Base_ABI_0.8_ENDPOINT_RC1.md">ABI 0.8: ENDPOINT</a></li>
<li><a href="ABI_REFERENCE/CePrUgna_OS_Base_ABI_0.9_EVENTS_RC1.md">ABI 0.9: EVENT</a></li>
<li><a href="ABI_REFERENCE/FLOWS_AND_OWNERSHIP.md">Flussi e proprietà delle sessioni</a></li>
<li><a href="../10_LINK/ENDPOINT_VERSIONS.txt">Versioni e contratti LINK correnti</a></li>
<li><a href="../08_RELEASE_VALIDATION/VERIFY_NEW_COMPONENTS.md">Verifiche e limiti di questa release</a></li></ul>
<p>La Unified è la distribuzione operativa e di sviluppo. Le versioni storiche sono conservate nel pool e nei supplementi. Per i percorsi correnti vedere <a href="../SOURCE_INVENTORY.md">inventario</a>; per le evidenze archiviate vedere <a href="../90_DOCUMENTATION/INDEX.md">indice storico</a>.</p>
</body></html>'''
doc=re.sub(r'{{example ([^}]+)}}', lambda m:example(m[1]),doc).replace('{{rows}}',rows)
(ROOT/'11_GUIDE/MANUALE_CEPR.html').write_bytes(doc.encode('utf-8'))
