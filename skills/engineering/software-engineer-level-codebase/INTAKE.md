# Intake — native question UI, one decision at a time

**Before any question:** read [QUESTION-UI.md](QUESTION-UI.md). Prefer Cursor `AskQuestion`, Claude `AskUserQuestion`, or the host’s equivalent. Fallback: plain chat, still one at a time.

Lookup first (do not ask if already clear from the repo): package manager, primary language, existing lint (eslint/oxlint/other), test runner, presence of `CONTEXT.md` / `AGENTS.md` / `CLAUDE.md` / `docs/adr/`, whether this skill was adopted before (`docs/agents/software-engineer-level-codebase.md`), ranked next actions from a prior adopt record.

Lead every picker with the **recommended default**.

---

### Q1 — Mode

**Ask via native question UI.**

> Which mode?

| Option | When |
|--------|------|
| `setup` (recommended if adopt already done and gaps include detection-patterns / risk-tiers) | Add baseline stubs |
| `harden` | Lint / API constraints from detection patterns |
| `audit` | Re-score gaps only |
| `deepen` | Architecture deepening |
| `verify` | Feature map + proof pack |
| `brownfield-loop` | Promises ↔ signals |
| `adopt` | First time in this project |

---

### Q2 — Project aim

**Ask via native question UI** (short text, or confirm prior aim).

> In one sentence, what is this project's aim?

If `docs/agents/software-engineer-level-codebase.md` already has an aim, offer: **Keep: \<aim\>** (recommended) | **Replace (type new)**.

---

### Q3 — Scope

**Ask via native question UI.**

> Scope for this run?

| Option | Meaning |
|--------|---------|
| **Agent environment + architecture seams** (recommended when improving agent readiness) | AGENTS/rules, eslint/oxlint seams, contract tests, detection-patterns, risk tiers, skill/prompt bloat — not a full product feature rewrite |
| Named path / subsystem | User types path |
| Whole repo | Broader, slower |

---

### Q4 — Brownfield vs greenfield

**Ask via native question UI.**

> Brownfield (existing product/promises) or greenfield (discovery)? Recommended: **brownfield**.

---

### Q5 — Risk tiers

**Ask via native question UI** (picker-only — see [QUESTION-UI.md](QUESTION-UI.md) anti-patterns).

> Confirm human-gated surfaces?

| Option |
|--------|
| **Accept recommended: data, money, auth/permissions, production migrations, irreversible ops** |
| **Customize (type in chat)** |

Do **not** paste project-specific bullets (ticket lifecycle, payments, RLS, …) into this question. Those belong in the adopt/report artifact **after** Accept: map the portable recommended set onto the project’s aim (example: Whoolt → ticket lifecycle / assignment, payments, RLS / service-role, DDL migrations, notification enqueue semantics).

---

### Q6 — Output form

**Ask via native question UI.**

> What should this run produce?

| Option |
|--------|
| **report only** (recommended on first pass of a scope) |
| tracker issue (GitHub/Linear/local) |
| implement after you confirm each change |

---

**Intake complete when** Q1–Q6 are answered. Then open the mode playbook in [MODES.md](MODES.md).

---

## Agent-env seams (follow-up pickers)

When Q3 = **Agent environment + architecture seams**, after intake open **one more** native question:

### Q7 — First gap to fill (from adopt ranking)

> Which gap first? Recommended: **setup — detection-patterns + risk-tiers (P4, P9)**.

| Option | Maps to |
|--------|---------|
| setup: detection-patterns + risk-tiers | P4, P9 |
| harden: first pattern → eslint/contract test | P2, P4 |
| verify: agent proof pack + feature-map | P7 |
| audit: prompt/AGENTS bloat (P6) only | P6 |
| deepen: shallow modules (P1) later | P1 |

Then enact that choice under the confirmed mode (or switch mode if Q1 disagrees — ask once to reconcile).
