# Principles / Principi — Software-Engineer-Level Codebase

Portable standard. Same principle **IDs** (`P1`…`P10`) in every project gap matrix. No project-specific paths.

Standard portabile. Stessi **ID** principio in ogni matrice gap. Nessun path specifico di progetto.

---

## P1 — Deep modules / Moduli profondi

**EN:** Prefer **deep modules**: lots of behavior behind a **simple interface**. Avoid webs of **shallow** modules.

- **Locality:** changes and bugs for one concept concentrate in one module.
- **Leverage:** capability per unit of interface the caller must learn.
- **Seam:** where modules meet — natural place for tests/adapters.
- Filesystem layout should match the mental map so a new agent (no memory) can navigate.

**IT:** Preferisci **moduli profondi**: tanta logica dietro un’**interfaccia semplice**. Evita reti di moduli **superficiali**.

- **Località:** modifiche e bug di un concetto restano in un solo modulo.
- **Leva:** capacità per unità di interfaccia che il chiamante deve imparare.
- **Seam (giunto):** dove i moduli si incontrano — posto naturale per test/adapter.
- Il layout del filesystem deve riflettere la mappa mentale, così un agente nuovo (senza memoria) sa navigare.

---

## P2 — Correction → constraint / Correzione → vincolo

**EN:** When a human or review corrects an agent mistake:

1. Change the **API** so the mistake is hard to express, **or**
2. Add a **deterministic check** (lint/type/test) that fires at violation time with a fix hint.

Do not rely on stale comments or prose-only rules. Prefer lint diagnostics over comment banks.

**IT:** Quando un umano o una review corregge un errore dell’agente:

1. Cambia l’**API** così l’errore è difficile da esprimere, **oppure**
2. Aggiungi un **controllo deterministico** (lint/type/test) che scatta alla violazione con un hint di fix.

Non affidarti a commenti stantii o sole regole in prosa. Preferisci diagnostiche lint alle banche di commenti.

---

## P3 — Code is memory / Il codice è memoria (no slop copiabile)

**EN:** Workarounds and bad patterns left in the tree train the next agent to copy them. Clean deprecated examples. Quick local fixes that paper over architecture (timers, silent catch-alls, dual implementations) are liabilities.

**IT:** Workaround e cattivi pattern lasciati nel repo addestrano il prossimo agente a copiarli. Pulisci esempi deprecati. Fix locali rapidi che mascherano l’architettura (timer, catch silenziosi, doppie implementazioni) sono passività.

---

## P4 — Detection patterns → ratchet / Pattern di rilevamento → cricchetto

**EN:** Keep a living list of recurring review/agent footguns (**detection patterns**). Periodically turn repeated human PR comments into lint/formatter rules or skills so you never say the same thing twice.

**IT:** Tieni una lista viva di errori ricorrenti di review/agente (**detection patterns**). Periodicamente trasforma i commenti PR umani ripetuti in regole lint/formatter o skill, così non ripeti mai la stessa cosa due volte.

---

## P5 — Feedback, understanding, ecosystem / Feedback, comprensione, ecosistema

**EN:** Legacy = high cost of safe change—not age.

- **Feedback:** automated tests / contract checks with the code.
- **Understanding:** executable specs or domain glossary kept current (not rotting docs alone).
- **Ecosystem:** reproducible build/test from a clean checkout.

Untested code committed today is already young legacy.

**IT:** Legacy = alto costo di cambiare in sicurezza—non l’età.

- **Feedback:** test automatici / contract check insieme al codice.
- **Comprensione:** specifiche eseguibili o glossario di dominio aggiornato (non solo doc che marcisce).
- **Ecosistema:** build/test riproducibili da un checkout pulito.

Il codice non testato commitato oggi è già legacy giovane.

---

## P6 — Thin harness / Harness sottile, tool efficienti

**EN:** Stronger models eat fat tool menus. Prefer a **computer** (scripts/shell/codemods) over many fine-grained agent tools. Measure **tokens/turns/cost**, not only pass rate. Retest harness and prompts when models upgrade; delete obsolete instructions.

**IT:** I modelli più forti “mangiano” menu di tool grassi. Preferisci un **computer** (script/shell/codemod) a tanti micro-tool per l’agente. Misura **token/turn/costo**, non solo il pass rate. Ritesta harness e prompt a ogni upgrade di modello; cancella istruzioni obsolete.

---

## P7 — Verification before automation / Verifica prima dell’automazione

**EN:** Give agents hands/eyes: run tests, drive the app, capture evidence (logs, screenshots, videos). Review **evidence**, not only diffs. Spend a large share of agent tokens on **verification**.

Order: constrain → clean slop → verification pack → **then** continuous automation / automerge talk.

**IT:** Dai all’agente mani/occhi: esegui test, guida l’app, cattura evidenze (log, screenshot, video). Revisiona le **evidenze**, non solo i diff. Spendi gran parte dei token in **verifica**.

Ordine: vincola → pulisci slop → pacchetto di verifica → **poi** parla di automazione continua / automerge.

---

## P8 — Brownfield vs greenfield / Promesse brownfield vs discovery greenfield

**EN:**

- **Brownfield:** customers already pay for it — encode **promises** (correctness, security, cost, latency) as continuous loops aiming **faster / cheaper / safer**.
- **Greenfield / PMF:** do **not** industrialize with a factory when you do not know what you want yet.

**IT:**

- **Brownfield:** i clienti lo pagano già — codifica le **promesse** (correttezza, sicurezza, costo, latenza) in loop continui verso **più veloce / più economico / più sicuro**.
- **Greenfield / product-market fit:** **non** industrializzare con una factory quando ancora non sai cosa vuoi.

---

## P9 — Risk tiers / Livelli di rischio

**EN:** Define what may be automated vs human-gated. Default human-required: data loss, money, auth/permissions, production migrations, irreversible “one-way doors.” Low-risk docs/tokens may use lighter gates once verification exists.

**IT:** Definisci cosa può essere automatizzato vs cosa richiede un umano. Di default umano obbligatorio: perdita dati, denaro, auth/permessi, migrazioni di produzione, “porte a senso unico” irreversibili. Doc/token a basso rischio possono usare gate più leggeri solo dopo che esiste la verifica.

---

## P10 — Aim-aware consistency / Consistenza consapevole dell’obiettivo

**EN:** The same principle IDs apply everywhere. Status may be `N/A` when a project's **aim** does not need that row (e.g. static marketing site vs ops platform). Never drop a principle silently—mark `N/A` with reason.

**IT:** Gli stessi ID di principio valgono ovunque. Lo status può essere `N/A` quando l’**obiettivo** del progetto non richiede quella riga (es. sito marketing statico vs piattaforma ops). Non eliminare mai un principio in silenzio—segna `N/A` con motivazione.
