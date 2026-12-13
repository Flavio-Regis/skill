# Native question UI (all agents)

**EN:** Intake and grilling decisions must open the host’s **native question / quiz UI** when the tool exists. Do not bury multiple-choice decisions only in plain chat if a picker is available.

**IT:** Le decisioni di intake e grill devono aprire la **UI domande nativa** dell’host quando esiste. Non lasciare le scelte multiple solo in chat se c’è un picker.

---

## Priority (try in order)

| Host | Tool / mechanism | Notes |
|------|------------------|-------|
| **Cursor** | `AskQuestion` (or current host “Ask user question” tool) | One question per call; include recommended default as first option when possible |
| **Claude Code** | `AskUserQuestion` | Same: one decision per call; options + allow “Other” when freeform needed |
| **Codex / Copilot / other** | That harness’s question / questionnaire tool if documented | Use it for structured picks |
| **Fallback (any)** | Plain chat, **one question at a time** | Only if no native tool exists or the call fails |

If the native tool errors (not found / denied), say so in one short line, then fall back to chat for that question only. Do not invent a fake HTML form.

---

## Rules

1. **One decision per question UI call.** Never batch Q1–Q6 into one picker unless the host explicitly supports multi-question forms and the user asked for batch.
2. **Recommended default** must be visible (first option or labeled “Recommended”).
3. **Freeform answers** (e.g. project aim): use a short text question, or options plus “Other / type in chat”.
4. **Facts from the repo** are looked up; only **decisions** go through the question UI.
5. Wait for the answer before the next question.

---

## Mapping for this skill

| Intake | Prefer |
|--------|--------|
| Q1 Mode | Multiple choice |
| Q2 Aim | Short text (or Other) |
| Q3 Scope | Multiple choice + path option |
| Q4 Brownfield/greenfield | Multiple choice |
| Q5 Risk tiers | Multiple choice (confirm recommended set / customize) |
| Q6 Output | Multiple choice |

Scoped follow-ups for **agent environment + architecture seams** (after intake): use the same native UI — see [INTAKE.md](INTAKE.md) § Agent-env seams.
