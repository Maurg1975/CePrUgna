# MusicDemo 0.3.0 Christmas Edition — Una stella che respira
**STABLE VIRTUAL VERIFIED — PRIVATE**. Promozione della Vector RC9 approvata, senza modifiche al binario, alla musica o al runtime. Il banner RC9 è mantenuto intenzionalmente. Non è autorizzata la pubblicazione sulla base di questo solo collaudo.

Caricare `module/MUSICDEMO.bin` nel client RC14 già collaudato (limite multivoce 15000 ms), quindi `MUSICDEMO RUN`. Se si cambia risoluzione, disconnettere, selezionare la nuova risoluzione e riconnettere prima del RUN. Per il pacchetto WEB separato usare le istruzioni incluse in esso.

Per ricompilare: `python prepare_vector.py` e `node module/build_packed_module.js`. Per i test: `node test_virtual.js` (4:3); su PowerShell `$env:ASPECT='16:9'` e ripetere il comando. I test sono su CPU virtuale con orologio simulato, audio stub e verifica geometrica. Non certificano hardware o ogni profilo live. Vedi RELEASE.md e PROVENANCE.md. I file in music_provenance conservano fonte musicale, attribuzione ed evidenze RC13; non costituiscono un nuovo ambiente autonomo di ricostruzione musicale. Unified originale invariata.

## Confezione Unified RC2 CLEAN
Questa copia non include l'MP3 né i cinque dump VECTOR_FRAMES*.json. Tutti rimangono nel pacchetto autonomo `CePrUgna_MusicDemo_v0.3.0_Christmas_STABLE_VIRTUAL_VERIFIED_PRIVATE.zip`. I test generano nuovamente i dump: eseguirli in una copia separata per non alterare il manifest. Per creare l'anteprima completa usare il pacchetto autonomo e il relativo MP3. Nessun dato necessario a MUSICDEMO RUN è stato rimosso.
