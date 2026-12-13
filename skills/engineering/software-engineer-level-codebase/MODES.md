# Modes

Use [PRINCIPLES.md](PRINCIPLES.md) IDs (`P1`…`P10`) and optional [SUGGESTIONS.md](SUGGESTIONS.md) rows (`S1`…) in every finding (EN+IT). Template: [gap-report-template.md](gap-report-template.md) (shipped inside this skill so user-wide mirrors stay complete).

---

## audit

**Goal:** Score the scoped area against the standard. No code changes.

### Steps

1. Explore the scope (and optional project glossary/ADRs if present).
2. For each principle P1–P10, assign status: `present` | `partial` | `missing` | `N/A` (with aim reason).
3. List evidence (paths, lint rules, tests)—facts only.
4. Rank up to 5 next actions by leverage for **this project's aim**.
5. Deliver the gap matrix; stop.

**Done when:** gap matrix complete; user has ranked next actions; **zero** file edits.

---

## setup

**Goal:** Add missing *baseline artifacts* at paths the user confirms. No deep refactors.

### Steps

1. From a prior audit or a quick scan, list missing baseline items (glossary stub, detection-patterns file, risk-tier note, feature-map stub, agent-docs pointer).
2. If scope is **agent environment + architecture seams**, prioritize: `detection-patterns` doc, risk-tiers note, AGENTS/skills pointer hygiene (P4, P6, P9). Ask path confirm via **native question UI** ([QUESTION-UI.md](QUESTION-UI.md)).
3. Propose exact paths (one batch); wait for confirm.
4. Write only confirmed files with minimal stubs that reference principle IDs (EN+IT short labels OK).
5. If lint tooling exists and user confirmed, add **one** sample enforceable rule or document how to add it. Do not flood the config.

**Done when:** confirmed stubs exist on disk; user knows what is still missing.

---

## deepen

**Goal:** Find deepening opportunities (shallow → deep modules); grill design; plan or implement only if output form allows.

### Steps

1. Explore for shallow modules, poor locality/leverage, dual implementations of one concept.
2. Present 3–7 candidates (problem, files, locality/leverage benefit, strength: Strong / Worth exploring / Speculative). Do **not** invent full interfaces yet.
3. Ask which candidate to explore.
4. Run grilling (or `/grilling` if installed)—one decision at a time.
5. If `/improve-codebase-architecture` or `/codebase-design` is installed, hand off for vocabulary/report patterns when helpful.
6. Output: design decisions + tiny-step plan; implement only if user confirmed implement.

**Done when:** one candidate grilled to shared understanding; plan or issue exists unless user stopped earlier.

---

## harden

**Goal:** Turn recurring mistakes into constraints; remove copyable slop.

### Steps

1. Collect recurring agent/review failures in scope (from detection-patterns file, PR comments, or user list).
2. For each: propose **API redesign** vs **lint/test**—recommend one.
3. Confirm which to enact.
4. Implement confirmed checks; clean or ticket old bad examples (P3).
5. Prefer lint messages that say how to fix.

**Done when:** ≥1 enforceable check added **or** one API constraint designed and accepted; slop cleaned or ticketed.

---

## verify

**Goal:** Agents can prove behavior, not only generate code.

### Steps

1. Draft a **feature map** for the scope (user-facing paths / critical flows).
2. List verification commands already in the repo (unit, contract, e2e, smoke).
3. Propose evidence pack: what the agent must run + what proof to attach (test output, screenshot path, etc.).
4. Confirm before adding scripts or CI jobs.
5. Emphasize token spend on verification (P7).

**Done when:** feature map + verification command list exist for the scope; user confirmed next wiring step or deferred.

---

## brownfield-loop

**Goal:** Encode existing promises as continuous faster/cheaper/safer loops—not greenfield PMF.

### Steps

1. List **promises** the product already makes (correctness, security, latency, cost, availability…).
2. For each: name the **feedback signal** (metric, test, alert, support volume).
3. Propose loop shapes that keep promises without inventing new product intent.
4. Block enabling automation if verify/harden gaps are still `missing` for those promises—say so explicitly (P7/P8).

**Done when:** promise list + signals documented; automation not enabled unless user explicitly overrides after seeing gaps.
