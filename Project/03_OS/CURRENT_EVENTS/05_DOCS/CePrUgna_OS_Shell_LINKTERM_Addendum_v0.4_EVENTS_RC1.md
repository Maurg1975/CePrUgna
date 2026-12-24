# Addendum LINKTERM 0.4 EVENTS RC1

Questo documento e Base ABI 0.9 aggiornano l'addendum ENDPOINT 0.3.
Audio, dati del modulo e input asincrono restano nella sessione della shell.
AWAIT consegna i frame al programma attivo senza un filtro per endpoint/opcode.
Un frame troppo grande viene trattenuto per la chiamata successiva.
INTEREST è il solo meccanismo di attivazione pointer/gamepad nel client corrente.
Il ritorno normale riprende il prompt esistente; l'OS disattiva i produttori.

I servizi dei profili restano separati: PCM, SOUND e SYNTH condividono EP7 ma
usano famiglie di opcode e stati distinti. DATA ricevuto dal browser è separato
da DATA inviato per LOAD. Il download di un oggetto completato è una scelta
esplicita dell'utente. Le operazioni locali View e fullscreen non cambiano
proprietà del flusso né trasporto. Vedere FLOWS_AND_OWNERSHIP e ABI 0.9 per i dettagli.
