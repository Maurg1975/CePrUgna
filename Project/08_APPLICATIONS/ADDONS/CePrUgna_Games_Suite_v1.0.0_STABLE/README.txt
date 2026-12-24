CePrUgna Games Suite v1.0.0 STABLE CLEAN — 05/11/2026

Undici giochi correnti con output a righe e meno frame LINK.
PROMOZIONE identity-preserving da v0.8.1 RC2: nessuna modifica
ai binari dei giochi. La RC2 ha passato sei confronti di testo sulle
tre grandi dame (vista normale e numerata), carico DATA con rilettura byte
per byte, test LINK / session ownership su UART e TCP emulati.

Hardware Tang confermato dall'utente:
  REVERSIGAME v0.3.1 RC1: gioco a zero giocatori, piu' fluido
  CHESSGAME, NAVALGAME, DAMAGAME: 02/11/2026
  BRAZILGAME, RUSSIANGAME, INTERNATIONALGAME: 02/11/2026 con OS 0.13.3 RC1,
  immagine identica a 0.13.3 STABLE.
CHECKERSGAME, SUDOKUGAME, FOURGAME, TRISGAME: confronti automatici PASS,
ma non rivendichiamo un collaudo individuale fisico sul Tang.

CARICAMENTO
  Avvia Browser Client 0.6.14 STABLE (o quello integrato nella Complete 2.0.0).
  Seleziona OS 09_REQUIRED_OS_STABLE/CePrUgna_OS_Shell_v0.13.3_DATA_OFFSET_STABLE.bin
  Da LINK Shell, LOAD PASTE FILE: 03_APPS/<gioco>/<gioco>_PASTE.txt.
  Esegui <NAMESPACE> RUN; prima UNLOAD <NAMESPACE> in RAW se gia' presente.
  I nomi RC1/RC2 interni ai file identificano i binari effettivamente validati;
  sono i binari CORRENTI della Games Suite 1.0.0 STABLE, non vecchi candidati.

ATTENZIONE: RUSSIANGAME 37992 byte, solo 8 byte liberi. Riavvia OS
prima di cambiare gioco; non caricare moduli contemporaneamente. Nessun
cambiamento a compilatore, SDK, firmware FPGA, ISA o regole dei giochi.

DIRS: 01_LIBRARIES/ 02_GAMES/ 03_APPS/ 05_TESTS/ 06_DOCS/
      07_TOOLS/ (historical baselines stored in the separate private archive)
      09_REQUIRED_OS_STABLE/.
I vecchi HTML di 04_BROWSER e i candidati RC1 rifiutati sono esclusi.

CHIUSURA FASE 1
La release 1.0.0 congela le applicazioni identiche alla 0.8.1 STABLE.
Nessuna nuova funzionalita, nessuna SDRAM esterna, test fisico della 1.0.0 non ancora eseguito.
