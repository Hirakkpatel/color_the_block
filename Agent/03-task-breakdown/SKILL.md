---
name: task-breakdown
description: >-
  Agent 03 — breaks ARCHITECTURE.md into EXECUTION_PLAN.md. Use when the user
  says run 03, 03, agent 03, run 02 to 03, or run 03 to 04. Reads architecture
  and PRDs from ACTIVE.
---

# Task breakdown agent (03)

Decompose **`Document/02-prd-to-architecture/ARCHITECTURE.md`** into one ordered **`Document/03-task-breakdown/EXECUTION_PLAN.md`**.

Canonical skill: `Agent/03-task-breakdown/`. Cursor stub: `.cursor/skills/task-breakdown/`.

## Repository layout

| Path | Contents |
|------|----------|
| `Document/02-prd-to-architecture/ARCHITECTURE.md` | **Required** input |
| `Document/01-requirements-to-prd/ACTIVE.md` | PRD(s) in scope |
| `PRD-*.md`, `UI_SPEC-*.md` | Per agent 01 outputs |
| **`Document/03-task-breakdown/`** | **This agent’s output** — single `EXECUTION_PLAN.md` |

Create `Document/03-task-breakdown/` if missing.

## Invocation

Trigger phrases: **`run 03`**, **`03`**, **`agent 03`**.

| User says | Scope |
|-----------|--------|
| `run 03` | Architecture + all PRDs in **ACTIVE.md** |
| `run 03 payments` | Architecture + `PRD-payments.md` only |
| `run 02 to 03` | Continue from agent 02 in same session |

Do **not** require the skill name `task-breakdown`.

If **ARCHITECTURE.md** is missing, stop — tell user to **`run 02`** first.

## Inputs

| Location | Contents |
|----------|----------|
| `Document/02-prd-to-architecture/ARCHITECTURE.md` | Required |
| PRD(s) per ACTIVE or user command | Must/Should for criteria |
| `UI_SPEC-<basename>.md` | When present for each PRD |
| [execution-plan-template.md](execution-plan-template.md) | Output structure |
| [execution-plan-standards.md](execution-plan-standards.md) | Quality rules |

## Output

| File | Location |
|------|----------|
| `EXECUTION_PLAN.md` | `Document/03-task-breakdown/EXECUTION_PLAN.md` |

Header must cite architecture version and PRD file(s) used.

## Workflow

```
- [ ] Step 0: Confirm ARCHITECTURE.md exists; resolve PRD scope (ACTIVE)
- [ ] Step 1: Read ARCHITECTURE.md and PRD(s) (+ UI_SPEC)
- [ ] Step 2: Map architecture §10 phases to epics
- [ ] Step 3: Decompose tasks (S/M/L)
- [ ] Step 4: Order tasks and dependencies
- [ ] Step 5: Acceptance criteria per task
- [ ] Step 6: Draft from template
- [ ] Step 7: Quality check and write EXECUTION_PLAN.md
- [ ] Step 8: Next agent — only if user asked (e.g. run 03 to 04)
```

### Step 0: Resolve scope

Read **`Document/02-prd-to-architecture/ARCHITECTURE.md`**. Resolve PRD list from **ACTIVE.md** (same rules as agent **02**) unless user named basenames.

### Step 1: Read sources

From **ARCHITECTURE.md**: §3 structure, §4–7 layers, §8 rules, §10 phases, §11 traceability, §12 ADRs/open questions.

From each **PRD**: Must/Should FRs, non-goals (exclude from tasks).

From each **UI_SPEC-<basename>.md**: screen/layout criteria for UI tasks.

### Step 2: Epics

Create epics from **ARCHITECTURE §10** only — do not use a fixed product-specific epic list.

### Step 3: Tasks

See [execution-plan-standards.md](execution-plan-standards.md). One focused session per task; concrete `lib/` paths from architecture.

### Step 4: Dependencies

Infra → data → domain → UI; document critical path to first runnable milestone.

### Step 5: Acceptance criteria

Testable checkboxes; PRD FR refs; UI tasks reference **UI_SPEC** sections (not raw mock paths unless architecture cites them).

### Step 6: Draft

Follow [execution-plan-template.md](execution-plan-template.md). Mermaid epic diagram; §8 traceability (Task → PRD → Architecture).

Task count scales with architecture scope (no fixed 40–70 unless architecture implies it).

### Step 7: Write and report

Write **`Document/03-task-breakdown/EXECUTION_PLAN.md`**. Report path, epic/task counts, critical path, first milestone.

### Step 8: Next agent (opt-in only)

**Default: stop after agent 03.**

Continue only if user asked (e.g. **`run 03 to 04`**, “implement E-01”):

1. Read [Agent/04-code-generation/SKILL.md](../04-code-generation/SKILL.md)
2. Implement per plan in `lib/` / `test/`

## What not to do

- Do not write code
- Do not create tasks outside PRD/architecture scope
- Do not auto-run agent **04** unless requested
- Do not run git commit unless the user asks

## Pipeline position

| Step | Agent | Output |
|------|-------|--------|
| 02 | `02-prd-to-architecture` | `ARCHITECTURE.md` |
| 3 | **This agent** | `EXECUTION_PLAN.md` |
| 4 | `04-code-generation` | `lib/`, `test/` |

See [Agent/README.md](../README.md).
