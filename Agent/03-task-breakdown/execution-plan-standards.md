# Execution plan standards (Agent 03)

## Scope

- One file: **`Document/03-task-breakdown/EXECUTION_PLAN.md`**.
- Planning only — no application code.

## Required inputs

| Input | Path |
|-------|------|
| Architecture | `Document/02-prd-to-architecture/ARCHITECTURE.md` |
| PRD(s) | From `Document/01-requirements-to-prd/ACTIVE.md` (or user-named in invocation) |
| UI spec | `UI_SPEC-<basename>.md` per PRD when file exists |

Optional: `Document/12-doc-consolidation-health/PRD.md` if in ACTIVE or user requests merged PRD only.

If `ARCHITECTURE.md` is missing, stop — user must **`run 02`** first.

## Task rules

| Rule | Guidance |
|------|----------|
| Size | Prefer **S** / **M**; split **XL** |
| IDs | Epics `E-01`…; tasks `T-001`… sequential |
| Dependencies | Acyclic; infra → data → domain → UI |
| Criteria | Testable checkboxes; map Must **FR-*** from PRDs |
| UI tasks | Criteria from matching **UI_SPEC-<basename>.md** §4–5 |

Epic count and names come from **ARCHITECTURE §10**, not a fixed template list.

## Outputs

| File | Location |
|------|----------|
| `EXECUTION_PLAN.md` | `Document/03-task-breakdown/EXECUTION_PLAN.md` |

Overwrite on full regeneration from same architecture + PRD set; otherwise merge affected epics and bump version.

## What not to do

- No tasks for PRD non-goals or architecture post-V1-only items
- No tasks beyond PRD/architecture scope
