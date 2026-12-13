# Skills for software-engineer-level codebases

[![Public](https://img.shields.io/badge/github-Flavio--Regis%2Fskill-blue)](https://github.com/Flavio-Regis/skill)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](./LICENSE)

**EN:** Agent skills for real engineers. Raise any repo to a **software-engineer-level** standard that stays safe under AI agents: deep modules, lint ratchets, verification before automation, aim-aware gaps. Question-first. English + Italian.

**IT:** Skill per agenti pensate per ingegneri veri. Porta qualsiasi repo a uno standard **software-engineer-level** sicuro con agenti AI: moduli profondi, ratchet lint, verifica prima dell’automazione, gap consapevoli dell’obiettivo. Question-first. Inglese + italiano.

These skills are small, editable, and composable. They do not take over your whole process. Hack them. Keep control.

---

## Installation (30-second setup)

A plugin can update itself. [skills.sh](https://skills.sh)-style installers copy editable files. Prefer one install path so you do not duplicate skills.

### 1. Get the skills

<details>
<summary><strong>Any agent / Cursor (editable files)</strong></summary>

```bash
npx skills@latest add Flavio-Regis/skill -a cursor
```

Or clone + symlink (stays current after `git pull`):

```bash
git clone https://github.com/Flavio-Regis/skill.git ~/cursor/skill
cd ~/cursor/skill && ./scripts/link-skills.sh
```

</details>

<details>
<summary><strong>Manual rsync</strong></summary>

```bash
git clone https://github.com/Flavio-Regis/skill.git ~/cursor/skill
rsync -a --delete ~/cursor/skill/skills/engineering/software-engineer-level-codebase/ \
  ~/.cursor/skills/software-engineer-level-codebase/
rsync -a --delete ~/cursor/skill/skills/engineering/software-engineer-level-codebase/ \
  ~/.agents/skills/software-engineer-level-codebase/
```

</details>

Install commands are also in [`.agents/install-block.md`](./.agents/install-block.md).

### 2. Install companions (recommended)

This repo does **not** vendor third-party trees. Install:

1. **[mattpocock/skills](https://github.com/mattpocock/skills)** — deepen, grill, TDD, triage ([skills.sh](https://skills.sh/mattpocock/skills))
2. **[pbakaus/impeccable](https://github.com/pbakaus/impeccable)** — frontend craft / DESIGN.md
3. Design helpers — see [COMPANION-SKILLS.md](./COMPANION-SKILLS.md)

### 3. Run `software-engineer-level-codebase`

In your agent, invoke **`software-engineer-level-codebase`**. The skill **must** open the host native question UI when available (Cursor `AskQuestion`, Claude `AskUserQuestion`, etc.) for intake. First time in a project: mode **`adopt`**. To improve agent readiness after adopt: scope **agent environment + architecture seams**.

---

## Why these skills exist

### #1: The agent shipped slop into a codebase that was not ready

**EN:** Speed without deep modules, lint constraints, and verification multiplies entropy. This skill encodes a portable standard (P1–P10) and an actionable checklist (S1–S34) in EN+IT.

**IT:** La velocità senza moduli profondi, vincoli lint e verifica moltiplica l’entropia. Questa skill codifica uno standard portabile (P1–P10) e una checklist (S1–S34) in EN+IT.

### #2: One process does not fit every project aim

**EN:** An ops platform and a marketing site share principle IDs; rows may be `N/A` when the aim does not need them. Consistency without false requirements.

**IT:** Una piattaforma ops e un sito marketing condividono gli ID di principio; le righe possono essere `N/A` se l’obiettivo non le richiede. Coerenza senza requisiti falsi.

---

## Agent skills

### Engineering ([skills/engineering](./skills/engineering/))

#### User-invoked

- **[software-engineer-level-codebase](./skills/engineering/software-engineer-level-codebase/SKILL.md)**: Adopt/audit/setup/deepen/harden/verify/brownfield-loop. Always ask decisions one at a time. [Principles EN+IT](./skills/engineering/software-engineer-level-codebase/PRINCIPLES.md) · [Suggestions EN+IT](./skills/engineering/software-engineer-level-codebase/SUGGESTIONS.md)

### Companion skills (external)

Full bilingual table with install links: **[COMPANION-SKILLS.md](./COMPANION-SKILLS.md)**

| Stack | Link |
|-------|------|
| Matt Pocock | https://github.com/mattpocock/skills |
| Impeccable | https://github.com/pbakaus/impeccable |
| Design-an-interface / design systems | See companion doc |

---

## Repo layout (Matt Pocock-style)

```text
skills/
  engineering/           # promoted skills
    README.md
    software-engineer-level-codebase/
AGENTS.md                # how agents maintain this repo
SCOPE.md                 # contribution bar
GLOSSARY.md              # EN+IT terms
CONTRIBUTING.md
COMPANION-SKILLS.md      # recommended external skills + links
CHANGELOG.md
scripts/link-skills.sh
.agents/install-block.md
```

---

## Rollout across your projects

| Step | EN | IT |
|------|----|----|
| 1 | Install this skill + companions | Installa questa skill + companion |
| 2 | `adopt` → aim → gap matrix | `adopt` → obiettivo → matrice gap |
| 3 | Optional `docs/agents/software-engineer-level-codebase.md` | Opzionale stesso file |
| 4 | Fill confirmed gaps only | Colma solo gap confermati |
| 5 | Fix skill friction here, then `git pull` + link | Fix friction qui, poi pull + link |

One project at a time. Question-first always.

---

## License

[MIT](./LICENSE)
