# Licenze di CePrUgna

**Unified Suite 3.8.0 STABLE · 29 dicembre 2026**

Il progetto è distribuito con licenze distinte per componente. La licenza principale è Apache 2.0. Le eccezioni riportate qui valgono anche per le copie incorporate, per i file generati e per i pacchetti estratti. Ogni titolare concede i diritti di cui dispone. Le condizioni complete sono nei testi richiamati sotto.

| Materiale | Licenza | Testo incluso |
|---|---|---|
| Software originale, sorgente e compilato | Apache-2.0 | [LICENSE](LICENSE) |
| Progetto FPGA, RTL e vincoli | CERN-OHL-P-2.0 | [CERN OHL permissiva](LICENSES/CERN-OHL-P-2.0.txt) |
| Manuali, specifiche e documentazione originali | CC-BY-4.0 | [Attribuzione 4.0](LICENSES/CC-BY-4.0.txt) |
| Trascrizione e dati musicali di MusicDemo Christmas | CC-BY-4.0 | [Attribuzione musicale](WEB/ATTRIBUZIONE_MUSICA.txt) |
| fake-indexeddb 6.2.4 nel client | Apache-2.0 | [Testo originale](11_BUILD/port/Apache.txt) |
| @noble/hashes 1.8.0 nel client | MIT | [Testo e copyright](LICENSES/MIT.txt) |
| Nome, logo, mascotte e icone | Permessi specifici | [Identità visiva](LICENSES/LicenseRef-CePrUgna-Brand.txt) |

## Software

Il progetto concede sotto **Apache License, Version 2.0** il software originale di CePrUgna, compresi compilatore, SDK, firmware, monitor, sistema operativo, macchina virtuale, client per browser, librerie, applicazioni, giochi, codice di MusicDemo, programmi di esempio, script, strumenti e prove. La stessa regola vale per sorgenti CePr e assembly, moduli, immagini binarie di avvio, configurazioni software e frammenti di codice dei manuali. I materiali con licenza specifica conservano i propri termini.

Si può usare, modificare e distribuire il software anche in prodotti commerciali. Quando si ridistribuisce, allegare la licenza, conservare gli avvisi applicabili, segnalare in modo visibile i file modificati e riprodurre le attribuzioni pertinenti di [NOTICE](NOTICE) secondo la sezione 4. Il semplice uso del compilatore o dell'editor non impone questa licenza ai programmi o ai dati dell'utente. Se si incorpora materiale della suite, si applicano i termini di quel materiale.

## Hardware e architettura

I file originali con estensione `.v`, `.cst`, `.sdc` e `.gprj` sotto `02_HARDWARE/` sono espressamente concessi come *Covered Source* sotto **CERN-OHL-P-2.0**. È consentito anche realizzare e vendere prodotti basati sul progetto. Conservare [l'avviso hardware](02_HARDWARE/NOTICE.txt), datare e descrivere le modifiche distribuite e rendere accessibili ai destinatari dei prodotti gli avvisi applicabili. Il firmware resta software anche quando si trova in questa cartella. I file diagnostici generati dal software, inclusi i simboli `.vh` e i dati `.hex`, seguono il software.

La descrizione dell'ISA R4A32 e dei protocolli rientra nella documentazione. La relativa licenza riguarda il testo e le figure originali. Le concessioni brevettuali del software e del progetto hardware hanno i limiti indicati rispettivamente nelle sezioni 3 di Apache 2.0 e 6 di CERN-OHL-P 2.0. Restano fuori i diritti di terzi su schede, strumenti di sintesi, componenti proprietari e marchi dei produttori.

## Documentazione

I testi e le illustrazioni originali di manuali, guide, specifiche, rapporti e istruzioni, anche in HTML, Markdown, PDF e DOCX, sono concessi sotto **CC BY 4.0**. Per condividerli o adattarli, citare il progetto, indicare la fonte e la licenza, conservare gli avvisi pertinenti e dichiarare le modifiche. Usare il collegamento al documento di origine quando disponibile. Le schermate possono includere grafica e contenuti con condizioni distinte.

Attribuzione suggerita per una guida adattata

> Progetto CePrUgna, *Programmare con CePr*, Unified Suite 3.8.0 STABLE, 2026. Fonte originale in `11_GUIDE/MANUALE_CEPR.html`. [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Testo adattato e abbreviato.

## Materiali con condizioni proprie

- **MusicDemo Christmas.** Johann Sebastian Bach, BWV 147, corali 6 e 10. Trascrizione di Vladimír Váša, 2018, [IMSLP n. 563034](https://imslp.org/wiki/Special:ImagefromIndex/563034), [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Il PDF di origine è conservato invariato. L'adattamento CePrUgna comprende estrazione digitale, riduzione a quattro voci, legature, semplificazione ritmica del secondo violino, tempo di 62 BPM, sintesi e rendering. La trascrizione e i dati musicali derivati conservano CC BY 4.0 anche negli eventi, nelle tabelle, nei moduli e nel client. Conservare [l'attribuzione](WEB/ATTRIBUZIONE_MUSICA.txt) e indicare ulteriori modifiche. I programmi di elaborazione e riproduzione originali seguono Apache 2.0.
- **Dipendenze incorporate.** Il file `11_BUILD/port/deps.js` e il client contengono porzioni raggruppate e minimizzate di fake-indexeddb 6.2.4 di Jeremy Scheff e @noble/hashes 1.8.0 di Paul Miller. Conservare i relativi testi e avvisi. Gli strumenti e i pacchetti installati a parte mantengono le licenze dei fornitori.
- **Identità visiva.** Sono esclusi dalle licenze aperte il logo, la mascotte RC4 e le relative varianti, inclusi `WEB/icons/`, `11_BUILD/port/Mascotte_RC4.svg` e le copie incorporate. È consentita la ridistribuzione della grafica nelle copie inalterate secondo [i permessi specifici](LICENSES/LicenseRef-CePrUgna-Brand.txt). Per presentare una propria versione modificata con un'identità distinta, sostituire la grafica identificativa. Si può citare CePrUgna per attribuzione e compatibilità.

## Distribuzioni e copie

Il file [CePrUgna.html](../CePrUgna.html) contiene le condizioni applicabili in **Credits and licenses**. Una copia è disponibile in [Licenze e crediti](WEB/licenze.html), anche offline. I testi di licenza, gli avvisi di terzi e le citazioni conservano le proprie condizioni. Le diciture storiche *PRIVATE*, *RC* e *STABLE* nei nomi dei componenti e nei verbali descrivono il loro stato al momento della prova. Questa mappa si applica ai materiali inclusi nella distribuzione 3.8.0 STABLE, senza modificare i termini delle precedenti distribuzioni o delle fonti esterne.

I testi integrali prevalgono sulle sintesi. Il progetto è fornito con le esclusioni di garanzia e i limiti di responsabilità previsti dalle rispettive licenze e dalla legge applicabile.
