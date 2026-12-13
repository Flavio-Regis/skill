# Principles — Software-Engineer-Level Codebase

Portable standard. Same principle **IDs** in every project gap matrix. No project-specific paths here.

## P1 — Deep modules

Prefer **deep modules**: lots of behavior behind a **simple interface**. Avoid webs of **shallow** modules.

- **Locality:** changes and bugs for one concept concentrate in one module.
- **Leverage:** capability per unit of interface the caller must learn.
- **Seam:** where modules meet — natural place for tests/adapters.
- Filesystem layout should match the mental map so a new agent (no memory) can navigate.

## P2 — Correction → constraint

When a human or review corrects an agent mistake:

1. Change the **API** so the mistake is hard to express, **or**
2. Add a **deterministic check** (lint/type/test) that fires at violation time with a fix hint.

Do not rely on stale comments or prose-only rules. Prefer lint diagnostics over comment banks.

## P3 — Code is memory (no copyable slop)

Workarounds and bad patterns left in the tree train the next agent to copy them. Clean deprecated examples. Quick local fixes that paper over architecture (timers, silent catch-alls, dual implementations) are liabilities.

## P4 — Detection patterns → ratchet

Keep a living list of recurring review/agent footguns (**detection patterns**). Periodically turn repeated human PR comments into lint/formatter rules or skills so you never say the same thing twice.

## P5 — Feedback, understanding, ecosystem

Legacy = high cost of safe change—not age.

- **Feedback:** automated tests / contract checks with the code.
- **Understanding:** executable specs or domain glossary kept current (not rotting docs alone).
- **Ecosystem:** reproducible build/test from a clean checkout.

Untested code committed today is already young legacy.

## P6 — Thin harness, efficient tools

Stronger models eat fat tool menus. Prefer a **computer** (scripts/shell/codemods) over many fine-grained agent tools. Measure **tokens/turns/cost**, not only pass rate. Retest harness and prompts when models upgrade; delete obsolete instructions.

## P7 — Verification before automation

Give agents hands/eyes: run tests, drive the app, capture evidence (logs, screenshots, videos). Review **evidence**, not only diffs. Spend a large share of agent tokens on **verification**.

Order: constrain → clean slop → verification pack → **then** continuous automation / automerge talk.

## P8 — Brownfield promises vs greenfield discovery

- **Brownfield:** customers already pay for it — encode **promises** (correctness, security, cost, latency) as continuous loops aiming **faster / cheaper / safer**.
- **Greenfield / PMF:** do **not** industrialize with a factory when you do not know what you want yet.

## P9 — Risk tiers

Define what may be automated vs human-gated. Default human-required: data loss, money, auth/permissions, production migrations, irreversible “one-way doors.” Low-risk docs/tokens may use lighter gates once verification exists.

## P10 — Aim-aware consistency

The same principle IDs apply everywhere. Status may be `N/A` when a project's **aim** does not need that row (e.g. static marketing site vs ops platform). Never drop a principle silently—mark `N/A` with reason.
