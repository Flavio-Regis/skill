# Adopt — wire the standard into this project

First run on a new project. **No large refactors.** Report + optional thin pointer files after confirm.

## Steps

### 1. Detect

Look up (do not ask if found):

- Repo remotes (`git remote -v`), GitHub owner/name via `gh repo view --json nameWithOwner` when available — **never hardcode** a GitHub login from memory
- Primary language, lint/test tooling
- `AGENTS.md` / `CLAUDE.md`
- Domain glossary (`CONTEXT.md` or similar), `docs/adr/`
- Existing `docs/agents/software-engineer-level-codebase.md` (prior adopt)

### 2. Confirm aim

Use intake **project aim**. Restate it in one line and ask: “Correct?”

### 3. Gap matrix

Score P1–P10 for the whole repo (or agreed scope) with status `present` | `partial` | `missing` | `N/A`.

For each `N/A`, one-line reason tied to **aim** (example: “static brochure site — no auth/money surfaces”).

Use [gap-report-template.md](gap-report-template.md).

### 4. Propose local pointer (optional)

Recommend writing (only after user says yes):

1. `docs/agents/software-engineer-level-codebase.md` — aim, last adopt date, gap matrix summary, link to this skill repo.
2. A short `## Software-engineer-level codebase` blurb in existing `AGENTS.md` **or** `CLAUDE.md` (edit whichever already exists; if neither exists, ask which to create—do not invent both).

Do not duplicate the full PRINCIPLES into the project—link to the skill.

### 5. Rank fill-ins

From `missing` / `partial` rows that are **not** `N/A`, recommend the next mode (`setup` / `harden` / `verify` / `deepen`) for the top 3. Wait for which to run next—or stop after report.

## Completion criterion

- Aim confirmed
- Gap matrix delivered
- Pointer files written **only** if confirmed
- Next mode chosen or explicitly deferred
- No drive-by refactors
