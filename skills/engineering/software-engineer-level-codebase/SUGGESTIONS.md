# Actionable suggestions / Suggerimenti operativi

Checklist distilled from the research talks (Tan, Factory, Pocock, Farley, Schmid, McCarthy, Finch, Lewis, …). Use with [PRINCIPLES.md](PRINCIPLES.md). Pick items that match the project **aim**; mark others `N/A`.

Checklist ricavata dai talk di ricerca. Usala con i principi. Scegli ciò che combacia con l’**obiettivo** del progetto; il resto `N/A`.

---

## Structure & architecture / Struttura e architettura

| # | EN | IT |
|---|----|----|
| S1 | Make the filesystem match your mental map of features/domains so agents can find code. | Fai coincidere il filesystem con la mappa mentale di feature/domini così gli agenti trovano il codice. |
| S2 | Prefer few **deep modules** with clear public interfaces over many shallow files. | Preferisci pochi **moduli profondi** con interfacce pubbliche chiare a tanti file superficiali. |
| S3 | Treat module interiors as gray boxes when tests lock behavior; invest taste at the **seams**. | Tratta l’interno dei moduli come scatole grigie se i test bloccano il comportamento; investi gusto ai **seam**. |
| S4 | From PRD/issues onward, name which modules and interfaces you will change and how you will test them. | Da PRD/issue in poi, nomina quali moduli e interfacce tocchi e come li testerai. |
| S5 | Run periodic architecture-deepening passes (human strategic, agent tactical)—grill designs before AFK refactors. | Fai passaggi periodici di approfondimento architetturale (umano strategico, agente tattico)—grilla il design prima di refactor AFK. |
| S6 | Shared vocabulary with the agent: module, interface, seam, adapter, locality, leverage. | Vocabolario condiviso con l’agente: modulo, interfaccia, seam, adapter, località, leva. |

---

## Constraints & hygiene / Vincoli e igiene

| # | EN | IT |
|---|----|----|
| S7 | Every recurring agent correction → **lint/API redesign** (not another comment). | Ogni correzione ricorrente all’agente → **lint/riprogetto API** (non un altro commento). |
| S8 | Prefer **lint diagnostics** over large comment banks; comments go stale and cannot enforce. | Preferisci **diagnostiche lint** a banche di commenti; i commenti invecchiano e non vincolano. |
| S9 | Ban or restrict APIs agents misuse (example pattern: ban `useEffect` in product code via lint). | Banna o limita API che gli agenti usano male (es. ban `useEffect` nel product code via lint). |
| S10 | Encode layer boundaries in **directories + forbidden imports** (lint), not prose alone. | Codifica i confini di layer in **directory + import vietati** (lint), non solo in prosa. |
| S11 | Clean workarounds agents would copy; don’t leave “justified” quick fixes as examples. | Pulisci workaround che gli agenti copierebbero; non lasciare fix rapidi “giustificati” come esempi. |
| S12 | Keep a **detection-patterns** log; ratchet repeated PR comments into lint/skills. | Tieni un log di **detection-patterns**; trasforma commenti PR ripetuti in lint/skill. |
| S13 | Stop agents writing unsolicited Markdown that becomes fake permanent rules. | Impedisci agli agenti di scrivere Markdown non richiesto che diventa regole false permanenti. |

---

## Tests & verification / Test e verifica

| # | EN | IT |
|---|----|----|
| S14 | No agent PR without a feedback harness (lint + tests/contract checks minimum). | Nessuna PR agente senza harness di feedback (lint + test/contract come minimo). |
| S15 | Characterization/contract tests before agents touch high-risk legacy areas. | Test di caratterizzazione/contract prima che gli agenti tocchino zone legacy ad alto rischio. |
| S16 | Maintain a **feature map** (user paths) for critical flows. | Mantieni una **feature map** (percorsi utente) per i flussi critici. |
| S17 | Give agents a reusable way to drive the app and save proof (CLI, screenshots, videos). | Dai agli agenti un modo riusabile per guidare l’app e salvare prove (CLI, screenshot, video). |
| S18 | Review **evidence** on PRs (walkthroughs, semantic diffs, validation video for UI)—not only line diffs. | Revisiona le **evidenze** sulle PR (walkthrough, semantic diff, video di validazione UI)—non solo i diff riga per riga. |
| S19 | Spend most agent tokens on **verification**, not only generation. | Spendi la maggior parte dei token agente in **verifica**, non solo in generazione. |
| S20 | Protect feedback, understanding, and buildability (pipeline from clean checkout). | Proteggi feedback, comprensione e buildabilità (pipeline da checkout pulito). |

---

## Harness & efficiency / Harness ed efficienza

| # | EN | IT |
|---|----|----|
| S21 | Prefer one verification/codemod **script** over many micro-tools. | Preferisci uno **script** di verifica/codemod a tanti micro-tool. |
| S22 | Pre-bake known unknowns: route maps, ADR indexes, glossaries as dense agent-readable facts. | Pre-calcola i known unknowns: mappe route, indici ADR, glossari come fatti densi leggibili dall’agente. |
| S23 | Capture migrations/upgrades as **deterministic recipes** with “receipts” so agents don’t burn millions of tokens rediscovering them. | Cattura migrazioni/upgrade come **ricette deterministiche** con “ricevute” così gli agenti non bruciano milioni di token a riscoprirle. |
| S24 | Audit skills/AGENTS for **prompt bloat**; delete rules the model already follows. | Audita skill/AGENTS per **prompt bloat**; cancella regole che il modello già segue. |
| S25 | On each major model upgrade, retest a thinner harness; compare tokens/turns + quality. | A ogni upgrade importante di modello, ritesta un harness più sottile; confronta token/turn + qualità. |
| S26 | Phase large work; one issue/task at a time—don’t dump whole task lists into one context. | Suddividi il lavoro grande; una issue/task alla volta—non scaricare liste intere in un solo contesto. |

---

## Trust, risk & ops / Fiducia, rischio e ops

| # | EN | IT |
|---|----|----|
| S27 | Risk tiers: auto-merge only low-risk (e.g. docs/tokens) after checks; human for data, money, auth, migrations. | Livelli di rischio: automerge solo basso rischio (es. docs/token) dopo i check; umano per dati, denaro, auth, migrazioni. |
| S28 | Sample post-merge agent PRs; fix the **environment** when the same failure repeats. | Campiona le PR agente post-merge; sistema l’**ambiente** se lo stesso fallimento si ripete. |
| S29 | Don’t automate merge/factory until lint + cleanup + verification inner loop works. | Non automatizzare merge/factory finché lint + cleanup + loop interno di verifica non funzionano. |
| S30 | Brownfield loops for existing **promises** (faster/cheaper/safer); don’t factory-ize greenfield discovery. | Loop brownfield per **promesse** esistenti (più veloce/economico/sicuro); non industrializzare la discovery greenfield. |
| S31 | Outer loop optional: tickets/Slack → triage → agent project (after inner loop is trusted). | Outer loop opzionale: ticket/Slack → triage → progetto agente (dopo che l’inner loop è affidabile). |
| S32 | Cap concurrent open agent PRs so review bots aren’t thrashed. | Limita le PR agente aperte in parallelo così i bot di review non collassano. |
| S33 | Keep spec ↔ code aligned with small loops (periodic compare; surface decisions to humans). | Tieni allineati spec ↔ codice con loop piccoli (confronto periodico; porta le decisioni agli umani). |
| S34 | Mine past chat/transcripts for repeated interventions → new skills or lints. | Estrai dai transcript le interventi ripetuti → nuove skill o lint. |

---

## How to use / Come usare

**EN:** On `adopt` / `audit`, score P1–P10 and tick relevant S# rows as `present` / `partial` / `missing` / `N/A`. Only implement what the user confirms for that project’s aim.

**IT:** In `adopt` / `audit`, valuta P1–P10 e spunta le righe S# rilevanti come `present` / `partial` / `missing` / `N/A`. Implementa solo ciò che l’utente conferma per l’obiettivo del progetto.
