# skill

Canonical skills repo for **Software-Engineer-Level-Codebase** — a portable, question-first standard so AI agents and humans can improve any project consistently, while filling gaps according to each project's **aim**.

**GitHub:** https://github.com/Flavio-Regis/skill (private)

## Skill

| Skill | Path |
|-------|------|
| `software-engineer-level-codebase` | [`skills/software-engineer-level-codebase/`](./skills/software-engineer-level-codebase/) |

## Install

### User-wide (all local Cursor / agent sessions)

```bash
# clone or pull
git clone git@github.com:Flavio-Regis/skill.git ~/cursor/skill
# or: cd ~/cursor/skill && git pull

# mirror into Cursor + agents skill roots
mkdir -p ~/.cursor/skills ~/.agents/skills
rsync -a --delete ~/cursor/skill/skills/software-engineer-level-codebase/ \
  ~/.cursor/skills/software-engineer-level-codebase/
rsync -a --delete ~/cursor/skill/skills/software-engineer-level-codebase/ \
  ~/.agents/skills/software-engineer-level-codebase/
```

After every update to this repo, re-run the two `rsync` lines.

### Per project (optional)

Prefer installing from this repo rather than copying skill source into every git history:

```bash
# If your environment supports the skills CLI:
npx skills add Flavio-Regis/skill --skill software-engineer-level-codebase

# Or symlink from a clone:
ln -s ~/cursor/skill/skills/software-engineer-level-codebase \
  /path/to/project/.agents/skills/software-engineer-level-codebase
```

Invoke in the agent by name: **software-engineer-level-codebase**.

## Rollout across projects

Do **one project at a time**. Always question-first.

| Step | Action |
|------|--------|
| 1 | Install / sync the skill (user-wide rsync above) |
| 2 | Run mode **`adopt`** → confirm **aim** → gap matrix (report only) |
| 3 | Optionally write `docs/agents/software-engineer-level-codebase.md` when confirmed |
| 4 | Run **`setup` / `harden` / `verify` / `deepen`** only for gaps you confirm for that aim |
| 5 | If the skill misfires → note friction → PR/fix this repo → re-sync mirrors |

### Suggested project order

1. Primary product / ops codebase (pilot — e.g. EV Repair Hub)
2. Other product apps (configurators, academy platforms)
3. Sites / brochure repos (expect more `N/A` principle rows)
4. Experiments / prototypes (lighter bar; still adopt for consistency)

### Consistency rule

- Same principle IDs **P1–P10** in every gap matrix
- Status may be `N/A` when the project's aim does not need that row — never drop a row silently
- Fill only **missing/partial** items the user confirms for that aim

## Modes (short)

| Mode | When |
|------|------|
| `adopt` | First time in a project |
| `audit` | Recurring health check |
| `setup` | Add baseline stubs |
| `deepen` | Architecture deepening |
| `harden` | Lint / API constraints |
| `verify` | Feature map + proof commands |
| `brownfield-loop` | Continuous promises (not greenfield PMF) |

## Principles

See [`skills/software-engineer-level-codebase/PRINCIPLES.md`](./skills/software-engineer-level-codebase/PRINCIPLES.md) (P1–P10).

## Pilot notes (2026-12-13)

First adopt on Whoolt EV Repair Hub recorded gaps in-repo under `docs/agents/software-engineer-level-codebase.md`. Skill friction fixed in this repo:

- Resolve GitHub owner from `gh` / remotes (do not hardcode)
- Gap template ships **inside** the skill package so `~/.cursor/skills` mirrors are complete

## License

Private repository — all rights reserved unless otherwise noted.
