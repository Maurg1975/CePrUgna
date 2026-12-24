# CePrUgna AUDIO7 / MUSIC WAVE programmabile — protocollo v0.2.1 STABLE

Promosso dalla v0.7.14 MUSIC CLOCK SYNC RC1, fisicamente provata con il modulo dimostrativo indipendente RC12 su Tang Nano 20K il 09-11-2026. Nessuna semantica per nomi di strumenti o musiche nel protocollo.

**Contesto**: endpoint AUDIO = 7, protocollo LINK esistente. Sessione: HELLO 0x40, BEGIN 0x41, STATUS 0x44 (8 byte), COMMIT 0x43, CANCEL 0x45; BATCH32 0x46 e vecchi WAVE_CHUNK 0x47 / WAVE_APPLY 0x48 immutati. I payload qui descritti sono inviati dopo BEGIN, prima di qualsiasi nota, in little endian. Ogni operazione richiede il proprio ACK STATUS.

| Opcode | Operazione | Payload | Seq STATUS |
|---|---|---|---|
| 0x49 | WAVE_CHUNK_SLOT | SID U16, SLOT U8, OFFSET U8, COUNT U8=64, 64 campioni signed8 | 250 |
| 0x4A | WAVE_APPLY_SLOT | SID U16, SLOT U8, HARMONICS U8 (1..128) | 249 |
| 0x4B | VOICE_SET | SID U16, VOICE U8, SLOT U8, VOLUME U8, ATTACK_MS U16, RELEASE_MS U16 | 248 |
| 0x4D | MUSIC_SYNC | SID U16, LEAD_MS U16 (500..3000) | 247 |
| 0x4C | BATCH_VOICE32 | SID U16, SEQ U8, COUNT U8; COUNT volte ONSET_MS U32, FREQ_MHZ U32, DURATION_MS U16, VELOCITY U8, VOICE U8 | SEQ |

Ogni SLOT 0..3 richiede quattro chunk in ordine agli offset 0,64,128,192 prima di APPLY. VOICE 0..3 può fare riferimento a uno slot condiviso. MUSIC_SYNC richiede la configurazione di quattro slot e voci completa e assenza di BATCH precedenti; dopo l'ACK fissa `anchor = AudioContext.currentTime + LEAD_MS/1000`. Il programma comincia quindi la musica.

VOLUME 0..255 e VELOCITY 1..255 si moltiplicano; ATTACK/RELEASE sono rampe lineari 0..1000ms con clamp per note corte. Non è MIDI né un inviluppo ADSR. I 256 campioni definiscono un periodo e vengono convertiti genericamente in `PeriodicWave`, armoniche 1..128, RMS normalizzato. Il browser non conosce il timbro, e non riceve streaming PCM continuo.

Limiti: 24 oscillatori pianificati, 2048 note, 252 gruppi, 8 note/gruppo, anticipo massimo 3200ms. STATUS: 0 OK, 2 audio non pronto, 3 SID errato, 4 fase/ordine errata, 5 campi invalidi, 6 anticipo eccessivo, 7 coda piena, 8 generatore non disponibile. La ritrasmissione STATUS6/7 è responsabilità del programma.

**Compatibilità**: opcode esistenti immutati; SOUND, SYNTH, PCM, TIMER, VECTOR e OS non modificati. Il client può mantenere un selettore di ascolto legacy, ma il percorso WAVE programmabile lo ignora.

**Limite di prova**: collaudo sul Tang effettuato con un programma musicale esterno alle suite; non certifica un test hardware esaustivo di tutti gli opcode/periferiche.
