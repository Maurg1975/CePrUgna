# Unified 2.5.50 — benchmark browser riportato dall'utente, 29 novembre 2026
Dati recuperati dalla conversazione del progetto, non da una nuova esecuzione indipendente. Database sintetico temporaneo; confronto degli ID esatti in modalità direct/cold/warm.

| Documenti | Direct (ms) | Cold index (ms) | Warm index (ms) | Match | Esito |
|---:|---:|---:|---:|---:|---|
| 1.000 | 1489.5 | 1624.4 | 390.1 | 1 | PASS |
| 10.000 | 16129.2 | 21239.3 | 6434.5 | 10 | PASS |
| 50.000 | 88103.9 | 103070.9 | 29845.9 | 50 | PASS |

Warm vs direct: 3.82x, 2.51x, 2.95x; cold è più lento di direct in questi campioni. Non sono mediane né garanzie di velocità. Nessuna prova autonoma di migrazione reale, riapertura, concorrenza multitab o smoke Tang per la 2.5.50 documentata in questi dati. Le prove precedenti restano archiviate, compreso il timeout Chromium.
