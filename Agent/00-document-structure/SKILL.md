---
name: document-structure
description: >-
  Agent 00 — creates Document/ folder tree for the pipeline. Use when the user
  says run 00, 00, or agent 00 (e.g. after copying Agent/ and .cursor/ into a project).
---

# Document structure agent (00)

Creates the **`Document/`** tree at the project root so agents **01–08**, **09A**, **09B**, and **10–12** have a known place for inputs and outputs. Run **once** when starting a project or after copying the agent kit from another repo.

Canonical skill: `Agent/00-document-structure/`. Cursor stub: `.cursor/skills/document-structure/`.

## Invocation

Trigger phrases: **`run 00`**, **`00`**, **`agent 00`**.

No filename required.

Examples:

- `run 00`
- `00`

## Inputs

| Location | Contents |
|----------|----------|
| [document-structure-manifest.md](document-structure-manifest.md) | Required folder list |
| [document-readme-template.md](document-readme-template.md) | `Document/README.md` content |
| [structure-report-template.md](structure-report-template.md) | `Document/00-document-structure/STRUCTURE_REPORT.md` |

## Outputs

| File / folder | Location |
|---------------|----------|
| Folder tree | Per manifest under `Document/` |
| `README.md` | `Document/README.md` |
| `STRUCTURE_REPORT.md` | `Document/00-document-structure/STRUCTURE_REPORT.md` |

Do **not** create `.docx` samples or empty placeholder files in `Requirements/`.

## Workflow

```
- [ ] Step 1: Run create-document-structure script (or create dirs manually)
- [ ] Step 2: Write Document/README.md from template
- [ ] Step 3: Write STRUCTURE_REPORT.md with created vs existing paths
- [ ] Step 4: Tell user next step (paste .docx, run 01)
```

### Step 1: Create directories

From project root (where `pubspec.yaml` or `Agent/` lives):

```powershell
powershell -ExecutionPolicy Bypass -File "Agent/00-document-structure/scripts/create-document-structure.ps1"
```

If the script fails, create each path in [document-structure-manifest.md](document-structure-manifest.md) manually.

### Step 2: Write Document/README.md

Fill [document-readme-template.md](document-readme-template.md) and write to **`Document/README.md`**. Overwrite if regenerating structure.

### Step 3: Write structure report

Fill [structure-report-template.md](structure-report-template.md) with date, project root, and a row per path (created / already existed). Write to **`Document/00-document-structure/STRUCTURE_REPORT.md`**.

### Step 4: Handoff

Tell the user:

- `Document/` is ready
- Paste requirement **`.docx`** into `Document/Requirements/`
- Run **`run 01 <filename>.docx`** → `PRD-<basename>.md` + **`ACTIVE.md`**
- **`run 12`** (optional, independent) — doc consolidation + health report; not required before **`run 02`**
- Then **`run 02`** (or **`run 01 to 02`**) → one **`Document/02-prd-to-architecture/ARCHITECTURE.md`** from PRDs in ACTIVE
- Then **`run 03`** (or **`run 02 to 03`**) → one **`Document/03-task-breakdown/EXECUTION_PLAN.md`** (needs architecture first)
- Then **`run 04`** (or **`run 03 to 04`**) → **`lib/`** / **`test/`** from **`EXECUTION_PLAN.md`** + **`ACTIVE.md`** PRDs
- Then **`run 05`** (or **`run 04 to 05`**) → **`Document/05-validation/VALIDATION_REPORT.md`**
- Then **`run 06`** (or **`run 05 to 06`**) → **`TEST_PLAN-<basename>.md`** per PRD + **`REGRESSION.md`** + **`test/`**
- When releasing: **`run 07`** → **`Document/07-deployment/DEPLOYMENT.md`** + build/deploy (default: debug Android + Firestore rules if changed; **Apple opt-in** — **`run 07 apple`**)
- After release (optional): **`run 08`** → **`Document/08-feedback-iteration/`** + inputs in **`Document/Feedback/`**
- **Independent** (optional, like **12**): **`run 10`** → git + continuity; **`run 11`** → commit/push when asked; **`run 09a`** / **`run 09b`** weekly; not in daily **01–06**

Do **not** auto-run agents 01–09b or **11** unless the user asks.

## What not to do

- Do not write PRD, architecture, or other agent 01+ artifacts
- Do not copy requirement content from other projects
- Do not run git commit unless the user asks

## Pipeline position

| Step | Agent | Output |
|------|-------|--------|
| 0 | **This agent** | `Document/` tree + README + STRUCTURE_REPORT |
| 1 | `01-requirements-to-prd` | `PRD-<basename>.md`, `UI_SPEC-<basename>.md`, `ACTIVE.md` |
| 2 | `02-prd-to-architecture` | `ARCHITECTURE.md` (one file) |
| 3 | `03-task-breakdown` | `EXECUTION_PLAN.md` (one file) |
| 4 | `04-code-generation` | `lib/`, `test/` (code at repo root) |
| 5 | `05-validation` | `VALIDATION_REPORT.md` (one file) |
| 6 | `06-automated-testing` | `TEST_PLAN-<basename>.md`, `REGRESSION.md`; tests in `test/` |
| 7 | `07-deployment` | `DEPLOYMENT.md`, `firestore-rules-state.json`; deploy artifacts in `build/` |
| 8 | `08-feedback-iteration` | `FEEDBACK_REPORT-*.md`, `ITERATION_BACKLOG.md` |
| 9A | `09a-behavioral-flow-modeling` | `RUNTIME_STEPS.md`, `RUNTIME_JOURNEYS.md` (weekly, independent) |
| 9B | `09b-behavioral-flow-testing` | `BEHAVIORAL_FLOW_TEST_REPORT.md` (weekly, independent) |
| 12 | `12-doc-consolidation-health` | Merged docs + `APPLICATION_HEALTH_REPORT.md` (weekly, independent) |

**Independent (not in table above):** `10-workspace-sync` → `WORKSPACE_SYNC_REPORT.md`; `11-repository-check-in` → `REPOSITORY_CHECKIN_REPORT.md`.

See [Agent/README.md](../README.md).
