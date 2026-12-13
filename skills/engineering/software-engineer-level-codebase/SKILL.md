---
name: software-engineer-level-codebase
description: Bring any repo to software-engineer-level readiness for AI agents. Use when auditing, adopting the shared standard across projects, hardening a codebase, or fixing missing SE-level gaps for a project's aims.
disable-model-invocation: true
---

# Software-Engineer-Level-Codebase

Raise a codebase to a **software-engineer-level** standard for humans and AI agents: deep modules, enforceable constraints, verification before automation, thin harnesses, aim-aware gaps.

Canonical source: `https://github.com/Flavio-Regis/skill`

## Hard rules

1. **No edits** until intake is complete and the user confirms mode + scope + risk.
2. Ask **one question at a time** via the host **native question UI** when available (Cursor `AskQuestion`, Claude `AskUserQuestion`, or equivalent). See [QUESTION-UI.md](QUESTION-UI.md). Recommend a default each time. Never dump a full questionnaire in plain chat if a picker exists.
3. **Never paste project-specific risk/seam lists into an intake question** — short option labels only. Domain mapping goes in the adopt/report artifact after Accept.
4. **Look up facts** in the repo; only ask for **decisions**.
5. Prefer **environment** changes (lint, layout, tests, scripts, seams) over prompt bloat. Default high-value scope: **agent environment + architecture seams**.
6. Order: **constrain (lint/API) → clean copyable slop → verification → then** automation talk.
7. If this skill is ambiguous or you skip a gate: **stop**, propose a fix to this skill in the `skill` repo, then continue.

Load [QUESTION-UI.md](QUESTION-UI.md) + [INTAKE.md](INTAKE.md), then [MODES.md](MODES.md). Principles (EN+IT): [PRINCIPLES.md](PRINCIPLES.md). Suggestions (EN+IT): [SUGGESTIONS.md](SUGGESTIONS.md). Adopt: [ADOPT.md](ADOPT.md).

## Process

### 1. Intake

Run the intake from [INTAKE.md](INTAKE.md) one question at a time until every decision is answered.

**Done when:** mode, project aim, scope, brownfield/greenfield, risk tiers, and output form are confirmed.

### 2. Enact the confirmed mode

| Mode | Open |
|------|------|
| `adopt` | [ADOPT.md](ADOPT.md) then gap matrix |
| `audit` | [MODES.md](MODES.md) § audit |
| `setup` | [MODES.md](MODES.md) § setup |
| `deepen` | [MODES.md](MODES.md) § deepen |
| `harden` | [MODES.md](MODES.md) § harden |
| `verify` | [MODES.md](MODES.md) § verify |
| `brownfield-loop` | [MODES.md](MODES.md) § brownfield-loop |

Compose installed skills when useful: `/grilling`, `/codebase-design`, `/improve-codebase-architecture`, `/request-refactor-plan`. Do not require them.

**Done when:** that mode's completion criterion in MODES.md / ADOPT.md is met.

### 3. Skill self-check

Before ending the run, ask yourself (and surface to the user if yes):

- Did I skip a required intake decision?
- Did I assume a project-specific path that is not portable?
- Did I implement without confirmation when output was report-only?

If yes → propose a concrete patch to this skill; do not hide the friction.

**Done when:** user has the report / artifacts / confirmed next step, and any skill friction is named.
