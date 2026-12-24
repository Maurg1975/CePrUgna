# CePrUgna Unified Suite 2.9.0 NAV RC3 — Mobile Test

Distribuzione 2.9.0 NAV RC3 con launcher launch.html e 97 asset web (33 programmi, 2 immagini boot). Collaudo server automatico; accettazione browser mobile ancora da effettuare. Nessuna Tang necessaria.

## A. HTTP sulla rete privata

1. Estrai il pacchetto sul PC. Chiudi il precedente server mobile.
2. Avvia START_MOBILE_HTTP.bat (Python 3.10+ sul PC). Consenti il firewall solo per reti private.
3. Connetti il telefono alla stessa rete Wi-Fi e apri l'indirizzo stampato (porta 8767). Nessun port forwarding.
4. Seleziona VIRTUAL / Browser (JavaScript), START CEPRUGNA, scegli HELLO o MUSICDEMO e premi LOAD INCLUDED MODULE. Dopo LOADED invia HELLO RUN o MUSICDEMO RUN con SEND LINE. ENABLE AUDIO se necessario.
5. HTTP consente il collaudo funzionale, non la PWA offline sulla LAN.

Se si usa la stessa origine della versione precedente, il catalogo dati rimane associato a quell'origine; esportare prima i dati importanti. Non cancellare i dati del sito. Per un collaudo separato si può usare START_MOBILE_HTTP.bat --port 8768 oppure START_MOBILE_HTTPS_TEST.bat --port 8444. Una porta diversa ha un catalogo distinto.

## B. HTTPS attendibile e offline


Preferire un hosting HTTPS privato già autorizzato, con certificato attendibile e nessuna condivisione pubblica, usando gli stessi file in `web/`. In alternativa, per un test locale su dispositivo personale, il server può creare un certificato temporaneo. Non installare CA su dispositivi gestiti dall'ente; non aggirare gli avvisi del browser. L'installazione di una CA è una scelta esplicita: aggiunge fiducia al dispositivo, quindi usare solo il certificato appena generato sul proprio PC e rimuoverlo subito dopo la prova. Non è richiesta per il primo test.

Opzione locale (facoltativa):

- Nel prompt Windows, nella cartella del pacchetto, eseguire `py -3 -m pip install -r requirements-https.txt` (oppure `python -m pip install -r requirements-https.txt` se non c'è py). Richiede accesso a PyPI salvo dipendenza già installata.
- Eseguire `START_MOBILE_HTTPS_TEST.bat`. Il server crea una CA di test con validità sette giorni e un certificato server con SAN per l'IP privato. Ogni avvio genera una CA nuova. La chiave privata della CA non viene scritta su disco. La chiave server rimane in `tls-local/`, fuori dai file serviti: non condividerla.
- Trasferire tramite un canale fidato (es. USB/AirDrop se disponibile) soltanto il file pubblico `CePrUgna_TEST_CA.cer` indicato nel terminale. Confrontare l'impronta SHA256 se il dispositivo la mostra. Android: Impostazioni > Sicurezza > Crittografia e credenziali > Installa un certificato > Certificato CA (nomi variabili). iPhone: installare il profilo del certificato nelle Impostazioni, poi Generali > Info > Impostazioni attendibilità certificati > abilita fiducia completa per questa CA temporanea. Se non si è sicuri, fermarsi e usare l'alternativa HTTPS autorizzata. Guide ufficiali: https://support.google.com/pixelphone/answer/2844832 e https://support.apple.com/it-it/102390 .
- Aprire sul telefono l'URL HTTPS stampato. Non proseguire in presenza di avvisi di certificato. Tenere il server attivo durante preparazione e installazione. Attendere `Offline runtime ready` con tutti gli asset presenti. Provare HELLO, EDITOR (con risorsa nuova di prova), backup, grafica e musica su questa origine HTTPS.
- Installare/Aggiungere alla schermata Home se il browser lo consente. Verificare che l'icona apra la stessa origine; se l'app Home usa un catalogo distinto, creare il documento di prova all'interno di quella app. Attendere ancora `Offline runtime ready`. Salvare il documento, chiudere l'app, attivare modalità aereo e disattivare Wi-Fi se rimasto acceso. Riaprire l'icona (oppure stessa URL dal browser), START CEPRUGNA, HELLO RUN, e verificare la persistenza della risorsa. Non ci si aspetta il ripristino dei moduli RAM: vanno ricaricati.
- Riattivare la rete, esportare eventuali risorse da conservare. Arrestare il server. Rimuovere la CA temporanea (solo quella appena installata) dal telefono; su iPhone rimuovere anche il profilo. Eliminare `tls-local/` dal PC. Non lasciare la CA attendibile dopo il test. Se si ripete la prova, usare una nuova CA e rimuovere quella vecchia.

Se disponi già di una coppia di file PEM per l'IP privato, il server accetta `py -3 mobile_server.py --bind IP_PC --cert certificato.pem --key chiave.pem`. Non trasferire la chiave al telefono.

## Esito richiesto
- HTTPS senza avvisi; Offline runtime ready; HELLO; EDITOR/F2 con documento di prova; EXPORT DATABASE (verificare download), audio.
- Installazione Home se disponibile; modalità aereo con Wi-Fi spento; riapertura app o stessa URL; START, HELLO, FILES e riapertura del documento salvato. Nessun ripristino automatico della RAM. Segnalare eventuali errori, modello telefono/browser se possibile. Rimuovere la CA temporanea e le chiavi dopo la prova.


Il collaudo reale mobile/offline della 2.9.0 NAV RC3 non è ancora confermato. I test server non equivalgono a un collaudo browser.
