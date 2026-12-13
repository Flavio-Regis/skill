# Intake — one question at a time

Ask in order. Wait for an answer before the next. Lead with the **recommended default**.

Lookup first (do not ask if already clear from the repo): package manager, primary language, existing lint (eslint/oxlint/other), test runner, presence of `CONTEXT.md` / `AGENTS.md` / `CLAUDE.md` / `docs/adr/`, whether this skill was adopted before (`docs/agents/software-engineer-level-codebase.md`).

---

### Q1 — Mode

> Which mode? Recommended: **`adopt`** if this project has never adopted the standard; otherwise **`audit`**.

Options: `adopt` | `audit` | `setup` | `deepen` | `harden` | `verify` | `brownfield-loop`

---

### Q2 — Project aim

> In one sentence, what is this project's aim? (e.g. “EV repair ops platform”, “marketing site”, “course LMS”)

No default—must hear from the user. This drives which gap rows are required vs `N/A`.

---

### Q3 — Scope

> Scope for this run? Recommended: **one directory or subsystem you name** (not the whole monorepo on first pass).

Options: named path | whole repo

---

### Q4 — Brownfield vs greenfield

> Is this work brownfield (existing product/promises) or greenfield (discovery)? Recommended: **brownfield**.

If greenfield: do not push factory/automation modes; prefer deepen/setup for structure only.

---

### Q5 — Risk tiers

> What must stay human-gated? Recommended: **data, money, auth/permissions, production migrations, irreversible ops** — everything else lighter after verification exists.

Confirm or adjust the list for this project.

---

### Q6 — Output form

> What should this run produce? Recommended: **report only** (gap matrix / findings; no code changes).

Options: `report only` | `tracker issue` (GitHub/Linear/local) | `implement after you confirm each change`

---

**Intake complete when** Q1–Q6 are answered. Then open the mode playbook.
