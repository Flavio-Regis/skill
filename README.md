# skill

Canonical skills repo for **Software-Engineer-Level-Codebase** — a portable, question-first standard so AI agents and humans can improve any project consistently, while filling gaps according to each project's **aim**.

## Skill

| Skill | Path |
|-------|------|
| `software-engineer-level-codebase` | [`skills/software-engineer-level-codebase/`](./skills/software-engineer-level-codebase/) |

## Install

### User-wide (all local Cursor / agent sessions)

```bash
# clone or pull
git clone git@github.com:dropflavioregis-debug/skill.git ~/cursor/skill

# mirror into Cursor + agents skill roots
mkdir -p ~/.cursor/skills ~/.agents/skills
rsync -a ~/cursor/skill/skills/software-engineer-level-codebase/ \
  ~/.cursor/skills/software-engineer-level-codebase/
rsync -a ~/cursor/skill/skills/software-engineer-level-codebase/ \
  ~/.agents/skills/software-engineer-level-codebase/
```

After updates to this repo, re-run the two `rsync` lines.

### Per project (optional)

Prefer installing from this repo rather than copying files into every git history:

```bash
# If your environment supports the skills CLI:
npx skills add dropflavioregis-debug/skill --skill software-engineer-level-codebase

# Or symlink from a clone:
ln -s ~/cursor/skill/skills/software-engineer-level-codebase \
  /path/to/project/.agents/skills/software-engineer-level-codebase
```

Then invoke the skill by name in the agent: **software-engineer-level-codebase**.

## Rollout across projects

Do **one project at a time**. Always question-first.

1. Install / sync the skill (above).
2. Run mode **`adopt`** → confirm aim → get gap matrix (report only).
3. Optionally write `docs/agents/software-engineer-level-codebase.md` when confirmed.
4. Run **`setup` / `harden` / `verify` / `deepen`** only for gaps you confirm for that aim.
5. If the skill misfires, note friction → fix this repo → re-sync mirrors.

### Suggested order

1. Primary product / ops codebase (pilot)
2. Other product apps
3. Sites / brochure repos (expect more `N/A` rows)
4. Experiments / prototypes (lighter bar; still adopt for consistency)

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

See [`skills/software-engineer-level-codebase/PRINCIPLES.md`](./skills/software-engineer-level-codebase/PRINCIPLES.md) (P1–P10). Same IDs in every project's gap matrix.

## License

Private repository — all rights reserved unless otherwise noted.
