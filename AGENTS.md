# Agent notes for this skills repo

Skills are organized into bucket folders under `skills/`:

- `engineering/`: promoted skills for daily code work (shipped and listed in the top-level README)

Every skill in `engineering/` must have a reference in the top-level `README.md` and a one-line entry in `skills/engineering/README.md`.

Each skill entry in the top-level `README.md` must link the skill name to its `SKILL.md`.

Install commands are copied from [`.agents/install-block.md`](./.agents/install-block.md).

Companion skills (Matt Pocock, Impeccable, design) are **not** vendored. Document them in [`COMPANION-SKILLS.md`](./COMPANION-SKILLS.md).

To (re)link promoted skills into local harness directories (`~/.cursor/skills`, `~/.agents/skills`), run [`scripts/link-skills.sh`](./scripts/link-skills.sh).

Language for domain terms in this repo: see [`GLOSSARY.md`](./GLOSSARY.md). Scope bar: [`SCOPE.md`](./SCOPE.md).
