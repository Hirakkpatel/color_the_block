---
name: behavioral-flow-modeling
description: >-
  Agent 09A — weekly user-journey model (RUNTIME_STEPS, RUNTIME_JOURNEYS). Independent
  of daily 01-06 and of agent 09B. Use run 09a, 09a weekly, or after major UI/PRD
  changes. Writes Document/09a-behavioral-flow-modeling/ only.
---

# Behavioral flow modeling agent (09A)

Maintains the **runtime behavior model** — step catalog and journey map — that **09B** uses on device. **09A does not run the app** and is **not** a daily pipeline step.

**Independent like agent 12** — typical cadence: **weekly** user-journey stability review, or ad hoc when PRD/UI/code changes materially.

Canonical skill: `Agent/09a-behavioral-flow-modeling/`. Cursor stub: `.cursor/skills/behavioral-flow-modeling/`.

## Independence (vs 09B and vs daily flow)

| | **09A** | **09B** | Daily **01–06** |
|---|--------|--------|------------------|
| Role | Model steps + journeys | Execute on device | Build product |
| Schedule | **Weekly** (recommended) | **Weekly** (recommended) | Per epic |
| Required before **07**? | **No** | **No** | **05** + **06** for release |
| Must run before **09B** same day? | **No** | — | — |

**09B** and **09A** are **siblings**, not a chain. Run both weekly for journey stability; order is flexible (`09a` then `09b` same week is fine but not mandatory).

## Repository layout

| Path | Contents |
|------|----------|
| `Document/01-requirements-to-prd/ACTIVE.md`, `PRD-*.md`, `UI_SPEC-*.md` | What to model |
| `Document/02-prd-to-architecture/ARCHITECTURE.md` | Modules, navigation |
| `Document/03-task-breakdown/EXECUTION_PLAN.md` | Recent **Done** UI (staleness hint) |
| `lib/` | Implemented UI truth |
| **`Document/09a-behavioral-flow-modeling/RUNTIME_STEPS.md`** | **Output** — `S-xxx` |
| **`Document/09a-behavioral-flow-modeling/RUNTIME_JOURNEYS.md`** | **Output** — `RT-xxx` |
| [modeling-standards.md](modeling-standards.md) | Schema, weekly cadence |
| [runtime-steps-template.md](runtime-steps-template.md), [runtime-journeys-template.md](runtime-journeys-template.md) | Scaffolds |

Create `Document/09a-behavioral-flow-modeling/` if missing.

## Invocation

Trigger phrases: **`run 09a`**, **`09a`**, **`agent 09a`**, **`run 09a weekly`**, **`journey model`**.

| User says | Scope |
|-----------|--------|
| `run 09a` / `run 09a weekly` | Refresh model for **ACTIVE** PRDs; update changelogs |
| `run 09a full` | Full catalog + P0 journeys |
| `run 09a delta` | One module / epic only |
| `run 09a crash` | Repair model from **08** / `Document/Feedback/` |

Do **not** require skill name `behavioral-flow-modeling`.

**Default: stop after 09A.** Do **not** auto-run **09B** unless user asks (`run 09a to 09b`).

## Outputs

| Output | Location |
|--------|----------|
| `RUNTIME_STEPS.md` | `Document/09a-behavioral-flow-modeling/` |
| `RUNTIME_JOURNEYS.md` | `Document/09a-behavioral-flow-modeling/` |

Do **not** write at repo root. Do **not** write `BEHAVIORAL_FLOW_TEST_REPORT.md` (**09B** only).

## Workflow

```
- [ ] Step 1: Scope (weekly refresh / full / delta / crash-driven)
- [ ] Step 2: Read PRD, UI_SPEC, ARCHITECTURE, relevant lib/
- [ ] Step 3: Update RUNTIME_STEPS.md
- [ ] Step 4: Update RUNTIME_JOURNEYS.md
- [ ] Step 5: Risk tags, P0 release_blocker, changelogs
- [ ] Step 6: Cross-check REG-* ; no orphan S-xxx in journeys
- [ ] Step 7: Report — note if agent 09b weekly should run (opt-in only)
```

Follow [modeling-standards.md](modeling-standards.md).

## Weekly cadence (recommended)

| When | Action |
|------|--------|
| **Weekly** (e.g. same day as **`run 09b`**) | Align model with current PRD + `lib/` |
| Major PRD or UI_SPEC change | Ad hoc **`run 09a`** |
| New feature first time | **`run 09a full`** for that feature |
| **08** crash on undocumented path | **`run 09a crash`** |

Agent **04** does **not** auto-trigger **09A**. After large UI epics, user may run **`run 09a delta`** — optional, not required.

## Relationship to agent 09B

| | |
|--|--|
| **09A** | Owns step/journey **definitions** |
| **09B** | Reads them; updates **Last result** per journey only |
| **Together weekly** | Model stays current + device proves journeys still pass |

If **09B** reports model gaps, user schedules **`run 09a`** — not automatic in one command.

## Relationship to agent 12

Both are **periodic / independent** — not in daily **01 → 06**:

| Agent | Focus |
|-------|--------|
| **12** | Doc merge + portfolio health (PRD, tests, code read-only) |
| **09A** | User-journey **model** (steps + RT journeys) |
| **09B** | User-journey **execution** on device |

## What not to do

- Do not run device tests (**09B**)
- Do not implement code (**04**)
- Do not auto-chain to **09B** or **07**
- Do not delete step IDs — deprecate

## Example invocations

- **`run 09a weekly`**
- **`run 09a delta`** after a big UI epic
- `@Agent/09a-behavioral-flow-modeling/SKILL.md`
