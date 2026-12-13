# Companion skills / Skill consigliate

**EN:** Install these alongside `software-engineer-level-codebase`. They are maintained upstream; this repo only recommends and links them.

**IT:** Installale insieme a `software-engineer-level-codebase`. Sono mantenute upstream; questo repo le consiglia e le linka.

---

## Matt Pocock — engineering process

| | |
|--|--|
| **Repo** | https://github.com/mattpocock/skills |
| **Install** | https://skills.sh/mattpocock/skills · `npx skills@latest add mattpocock/skills` |
| **Philosophy** | Small, composable skills for real engineers (not vibe-coding process kits) |

### Recommended skills / Skill consigliate

| Skill | EN | IT | Link |
|-------|----|----|------|
| `setup-matt-pocock-skills` | Run once per repo (tracker, labels, domain docs) | Esegui una volta per repo | [SKILL](https://github.com/mattpocock/skills/tree/main/skills/engineering/setup-matt-pocock-skills) |
| `improve-codebase-architecture` | Scan for deepening opportunities, HTML report, grill | Scansiona opportunità di approfondimento, report HTML, grill | [SKILL](https://github.com/mattpocock/skills/tree/main/skills/engineering/improve-codebase-architecture) |
| `codebase-design` | Vocabulary: deep modules, seams, locality, leverage | Vocabolario: moduli profondi, seam, località, leva | [SKILL](https://github.com/mattpocock/skills/tree/main/skills/engineering/codebase-design) |
| `grill-me` / `grilling` | Relentless one-question interview | Intervista inesorabile una domanda alla volta | [grill-me](https://github.com/mattpocock/skills/tree/main/skills/productivity/grill-me) · [grilling](https://github.com/mattpocock/skills/tree/main/skills/productivity/grilling) |
| `grill-with-docs` | Grill + update glossary/ADRs | Grill + aggiorna glossario/ADR | [SKILL](https://github.com/mattpocock/skills/tree/main/skills/engineering/grill-with-docs) |
| `tdd` | Red-green-refactor | Red-green-refactor | [SKILL](https://github.com/mattpocock/skills/tree/main/skills/engineering/tdd) |
| `request-refactor-plan` / `to-tickets` | Tiny commits / tracer tickets | Commit piccoli / ticket tracer | [engineering](https://github.com/mattpocock/skills/tree/main/skills/engineering) |
| `ask-matt` | Router over Matt's user-invoked skills | Router sulle skill user-invoked di Matt | [SKILL](https://github.com/mattpocock/skills/tree/main/skills/engineering/ask-matt) |

**When with SE-level / Quando usarle con SE-level**

- After `audit` finds shallow modules → `improve-codebase-architecture` + `codebase-design`
- During `deepen` / `harden` design decisions → `grilling` / `grill-with-docs`
- Before implementing confirmed gaps → `tdd` / `to-tickets`

---

## Impeccable — frontend craft

| | |
|--|--|
| **Repo** | https://github.com/pbakaus/impeccable |
| **Skill name** | `impeccable` |
| **Use for** | Design, redesign, critique, polish, hierarchy, typography, color, motion, DESIGN.md / product UI craft |

**EN:** Reach for Impeccable when the gap is **visual/UX craft**, not domain seams or lint ratchets.

**IT:** Usa Impeccable quando il gap è **craft visuale/UX**, non seam di dominio o ratchet lint.

---

## Design (interfaces & systems)

| Skill / source | EN | IT | Link |
|----------------|----|----|------|
| `design-an-interface` | Multiple radically different module/API shapes (“design it twice”) | Più forme di API/modulo radicalmente diverse | Often via Matt ecosystem / local agents skills; see [Philosophy of Software Design](https://www.amazon.com/Philosophy-Software-Design-2nd/dp/173210221X) |
| `frontend-design` | Distinctive visual direction when building UI | Direzione visuale distintiva in UI | Cursor / Anthropic skill catalogs (local: `frontend-design`) |
| `design-system` / `create-design-md` | Capture tokens and DESIGN.md | Cattura token e DESIGN.md | Local agents skills; pair with Impeccable |
| Apple HIG review | Cross-platform UI review vs Apple HIG | Review UI vs HIG Apple | Project skill `apple-design` when present in the repo |
| `better-ui` / `better-layout` / `better-typography` / `better-colors` / `better-accessibility` | Focused UI improvement passes | Passaggi mirati di miglioramento UI | Local `.agents/skills/better-*` when installed |

**EN:** SE-level owns **structure, constraints, verification**. Design companions own **look, feel, and interface shape**.

**IT:** SE-level governa **struttura, vincoli, verifica**. Le companion di design governano **aspetto, feeling e forma delle interfacce**.

---

## Suggested stack / Stack suggerito

```text
1. Flavio-Regis/skill          → software-engineer-level-codebase (adopt/audit)
2. mattpocock/skills          → setup + deepen + grill + tdd
3. pbakaus/impeccable         → UI craft when the surface is visual
4. design-an-interface        → when reshaping a module API
```
