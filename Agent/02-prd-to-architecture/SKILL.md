---
name: prd-to-architecture
description: >-
  Agent 02 — PRD(s) to implementation architecture. Use when the user says run 02,
  02, agent 02, or run 01 to 02 / run 02 to 03. Reads ACTIVE.md and PRD-*.md;
  writes Document/02-prd-to-architecture/ARCHITECTURE.md for Flutter.
---

# PRD → Architecture Agent

Turn PRD(s) in scope into **`Document/02-prd-to-architecture/ARCHITECTURE.md`** for Flutter implementation planning.

Canonical skill: `Agent/02-prd-to-architecture/`. Cursor stub: `.cursor/skills/prd-to-architecture/`.

## Repository layout

| Path | Contents |
|------|----------|
| `Document/01-requirements-to-prd/ACTIVE.md` | Which PRD(s) are in scope (from agent **01**) |
| `Document/01-requirements-to-prd/PRD-*.md` | Per-source PRDs |
| `Document/01-requirements-to-prd/UI_SPEC-*.md` | Per-source UI specs (when present) |
| `Document/12-doc-consolidation-health/PRD.md` | Optional merged PRD (if in ACTIVE or user request) |
| **`Document/02-prd-to-architecture/`** | **This agent’s output** |

Create `Document/02-prd-to-architecture/` if missing. Do not write `ARCHITECTURE.md` at project root.

## Invocation

Trigger phrases: **`run 02`**, **`02`**, **`agent 02`**.

| User says | PRD scope |
|-----------|-----------|
| `run 02` | All PRDs listed in **`ACTIVE.md`** |
| `run 02 payments` | `PRD-payments.md` (+ matching `UI_SPEC-payments.md` if exists) |
| `run 02 payments onboarding` | Those two PRDs only |
| `run 02 merged` | `Document/12-doc-consolidation-health/PRD.md` (must exist) |

Chained from agent **01**: **`run 01 to 02`** continues into this agent in the same session.

Do **not** require the skill name `prd-to-architecture` in the user message.

If **ACTIVE.md** is missing or empty, stop and tell the user to run **`run 01 <file>.docx`** first (or list PRD paths manually in the command).

## Inputs

| Location | Contents |
|----------|----------|
| `Document/01-requirements-to-prd/ACTIVE.md` | PRD(s) in scope (required unless user names PRDs) |
| `PRD-*.md` / merged PRD | Per [architecture-standards.md](architecture-standards.md) |
| `UI_SPEC-*.md` | Same basename as PRD when file exists |
| `Document/Requirements/mock-ui/` | Optional layout reference |
| `lib/`, `pubspec.yaml` | Optional — align with existing code if present |
| [architecture-template.md](architecture-template.md) | Output structure |
| [architecture-standards.md](architecture-standards.md) | Quality rules |

## Output

| File | Location |
|------|----------|
| `ARCHITECTURE.md` | `Document/02-prd-to-architecture/ARCHITECTURE.md` |

Header **Source PRD** must list every PRD file read (paths + versions from PRD headers).

## Workflow

```
- [ ] Step 0: Resolve PRD scope (ACTIVE or user list)
- [ ] Step 1: Read all PRDs (+ UI_SPEC when present)
- [ ] Step 2: Extract implementable scope (Must/Should vs Could/Won't)
- [ ] Step 3: Stack and layering (from PRD + repo)
- [ ] Step 4: Domain, data, presentation mapping
- [ ] Step 5: Draft from template
- [ ] Step 6: Quality check (standards)
- [ ] Step 7: Write ARCHITECTURE.md
- [ ] Step 8: Next agent — only if user asked (e.g. run 02 to 03)
```

### Step 0: Resolve PRD scope

Parse **`Document/01-requirements-to-prd/ACTIVE.md`** (lines under “Per-source PRDs” / bullet list). Resolve each entry to a full path under `Document/01-requirements-to-prd/` or `Document/12-doc-consolidation-health/`.

If user named basenames in the command, use those instead of the full ACTIVE list (intersection if both provided — use user list).

### Step 1: Read PRDs

For **each** PRD in scope, read the full file. For each basename, read **`UI_SPEC-<basename>.md`** if it exists.

Capture: version, Must/Should FRs (§6), data (§7), screens (§8), rules (§9), non-goals (§3.3), open questions (§12).

### Step 2: Scope for V1

See [architecture-standards.md](architecture-standards.md). Combine scope across PRDs; flag cross-PRD conflicts in §12.

### Step 3: Stack and principles

Derive from PRD §11 and non-goals. Use Flutter defaults in standards only when PRD is silent. Inspect `lib/` if the repo already has code — document actual patterns, do not fight existing structure without noting ADR.

### Step 4: Design mapping

Map PRD modules to `lib/` structure (screens, services, models). Map screens to UI_SPEC when present. Include mermaid for layers and navigation.

### Step 5: Draft from template

Follow [architecture-template.md](architecture-template.md). Use **ADR-###** IDs.

### Step 6: Quality check

- [ ] Every Must FR from every PRD in scope has architecture coverage
- [ ] Non-goals excluded from V1 phases
- [ ] R-* rules have enforcement in §8.1
- [ ] PRD open questions in §12, not silently closed
- [ ] No features beyond PRDs in scope

### Step 7: Write output

Write **`Document/02-prd-to-architecture/ARCHITECTURE.md`**. Report:

- Output path
- PRD file(s) and versions used
- V1 phase summary
- Open question / ADR counts

### Step 8: Next agent (opt-in only)

**Default: stop after agent 02.**

Continue only if the user asked (e.g. **`run 02 to 03`**, “architecture and execution plan”):

1. Read [Agent/03-task-breakdown/SKILL.md](../03-task-breakdown/SKILL.md)
2. Produce `Document/03-task-breakdown/EXECUTION_PLAN.md`

## What not to do

- Do not implement code
- Do not contradict PRD Must requirements
- Do not read requirement `.docx` files (agent **01** only)
- Do not auto-chain to agent **03** unless requested
- Do not run git commit unless the user asks

## Pipeline position

| Step | Agent | Output |
|------|-------|--------|
| 01 | `01-requirements-to-prd` | `PRD-*.md`, `ACTIVE.md` |
| 12 | `12-doc-consolidation-health` | Optional merge + health |
| 2 | **This agent** | `Document/02-prd-to-architecture/ARCHITECTURE.md` |
| 3 | `03-task-breakdown` | `Document/03-task-breakdown/EXECUTION_PLAN.md` |

See [Agent/README.md](../README.md).
