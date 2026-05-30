# Document

Product documentation and inputs for this app. Folder layout created by **agent 00** (`run 00`).

## Layout

```text
Document/
├── Requirements/              ← paste .docx here; optional mock-ui/
├── 00-document-structure/    ← agent 00 report
├── 01-requirements-to-prd/   ← run 01: PRD-<name>.md per .docx
├── 02-prd-to-architecture/   ← run 02: one ARCHITECTURE.md (from ACTIVE PRDs)
├── 03-task-breakdown/        ← run 03: one EXECUTION_PLAN.md (needs ARCHITECTURE.md)
├── 04-code-generation/       ← optional agent 04 notes (app code lives in lib/, test/)
├── 05-validation/            ← run 05: one VALIDATION_REPORT.md
├── 06-automated-testing/     ← run 06: TEST_PLAN-<name>.md per PRD + REGRESSION.md
├── 07-deployment/            ← run 07: DEPLOYMENT.md, firestore-rules-state.json
├── Feedback/                 ← user inputs for run 08 (notes, analytics, crashes)
├── 08-feedback-iteration/    ← run 08: FEEDBACK_REPORT-*.md, ITERATION_BACKLOG.md
├── 09a-behavioral-flow-modeling/  ← run 09A: RUNTIME_STEPS.md, RUNTIME_JOURNEYS.md
├── 09b-behavioral-flow-testing/     ← run 09B (weekly): BEHAVIORAL_FLOW_TEST_REPORT.md
├── 10-workspace-sync/          ← run 10 (independent): WORKSPACE_SYNC_REPORT.md
├── 11-repository-check-in/     ← run 11 (independent): REPOSITORY_CHECKIN_REPORT.md
├── 12-doc-consolidation-health/  ← run 12 (optional): merge + health report
└── …                         ← one folder per agent (see Agent/README.md)
```

| Path | Purpose |
|------|---------|
| **`Requirements/`** | Raw inputs — Word `.docx`, optional `mock-ui/` |
| **`01-requirements-to-prd/`** | `PRD-*.md`, `UI_SPEC-*.md`, **`ACTIVE.md`** |
| **`12-doc-consolidation-health/`** | Merged `PRD.md`, `TEST_PLAN.md`, `APPLICATION_HEALTH_REPORT.md` |
| **`02-prd-to-architecture/`** | Single **`ARCHITECTURE.md`** |
| **`03-task-breakdown/`** | Single **`EXECUTION_PLAN.md`** |
| **`04-code-generation/`** | Optional session notes from agent 04 (not `lib/`) |
| **`05-validation/`** | Single **`VALIDATION_REPORT.md`** |
| **`06-automated-testing/`** | **`TEST_PLAN-<basename>.md`** per PRD + **`REGRESSION.md`** |
| **`07-deployment/`** | **`DEPLOYMENT.md`**, **`firestore-rules-state.json`** (rules deploy tracking) |
| **`Feedback/`** | User feedback drops for agent **08** |
| **`08-feedback-iteration/`** | **`FEEDBACK_REPORT-*.md`**, **`ITERATION_BACKLOG.md`** |
| **`09a-behavioral-flow-modeling/`** | **`RUNTIME_STEPS.md`**, **`RUNTIME_JOURNEYS.md`** — weekly model (**09A**, independent) |
| **`09b-behavioral-flow-testing/`** | **`BEHAVIORAL_FLOW_TEST_REPORT.md`** — weekly behavioral flow testing (**09B**, independent) |
| **`10-workspace-sync/`** | **`WORKSPACE_SYNC_REPORT.md`** — independent (**10**, not in daily 00–06) |
| **`11-repository-check-in/`** | **`REPOSITORY_CHECKIN_REPORT.md`** — independent (**11**, commit when you ask) |
| **`<other agent-folder>/`** | That agent’s outputs only |
| **`Agent/`** (repo root) | Agent kit — not generated content |

**Application code** from agent **04** is in **`lib/`**. **Tests** from agent **06** are in **`test/`** (repo root).

## Independent — agents 10 & 11 (git)

| Agent | Command | Output |
|-------|---------|--------|
| **10** | **`run 10`** | `10-workspace-sync/WORKSPACE_SYNC_REPORT.md` — fetch/status + continuity |
| **11** | **`run 11`** | `11-repository-check-in/REPOSITORY_CHECKIN_REPORT.md` — commit/push when you ask |

**Not** part of daily **00–06**. **10** does not commit; **11** does not pull.

## Quick start — daily (agents 00–06)

1. **`run 00`** — create this structure (once per project, or after copying `Agent/` + `.cursor/`).
2. Paste `your-brief.docx` into **`Requirements/`**.
3. **`run 01 your-brief.docx`** → `PRD-<basename>.md` + **`ACTIVE.md`** (same basename).
4. **`run 02`** → `ARCHITECTURE.md` · **`run 03`** → `EXECUTION_PLAN.md` · **`run 04`** → `lib/` · **`run 05`** → validation · **`run 06`** → `TEST_PLAN-<basename>.md` + `REGRESSION.md` + `test/`.

Chains (`run 04 to 05`, `run 05 to 06`, `run 06 to 07`, `run 07 to 08`, etc.) only when you ask.

**Release:** **`run 07`** after **05** + **06** (default: debug APK + Firestore rules if changed; **`run 07 apple`** for Apple). Optional **`run 12`** before store upload.

## Optional — agent 08 (feedback)

**`run 08`** — after release or on a schedule. Drop inputs in **`Document/Feedback/`** → **`FEEDBACK_REPORT-<id>.md`** + **`ITERATION_BACKLOG.md`** in **`08-feedback-iteration/`**. Report only; routes **`IT-xxx`** to agents **01–07**. Does not edit code.

## Weekly — agents 09A + 09B (user journey stability)

Independent like **12** — **not** in daily **01 → 06**; **not** required before **`run 07`**.

| Agent | Say | Output |
|-------|-----|--------|
| **09A** | **`run 09a`** / **`run 09a weekly`** | `09a-behavioral-flow-modeling/RUNTIME_STEPS.md`, `RUNTIME_JOURNEYS.md` |
| **09B** | **`run 09b`** / **`run 09b weekly`** | `09b-behavioral-flow-testing/BEHAVIORAL_FLOW_TEST_REPORT.md` |

Run both weekly; order is flexible. Bootstrap model once with **`run 09a`** before first **`run 09b`**. Chain only if user asks: **`run 09a to 09b`**.

## Optional — agent 12 (portfolio)

**`run 12`** — merges all `PRD-*.md` + all `TEST_PLAN-*.md` from **01** / **06**, audits **`lib/`** (read-only) → `APPLICATION_HEALTH_REPORT.md`. Typical: weekly; **not** required before **`run 02`**.

## Agent 04 — inputs & outputs

| | Path |
|---|------|
| **In** | `03-task-breakdown/EXECUTION_PLAN.md`, `02-prd-to-architecture/ARCHITECTURE.md`, `01-requirements-to-prd/ACTIVE.md`, `PRD-*.md`, `UI_SPEC-*.md` (UI tasks) |
| **Out** | `lib/`, `test/`; plan tasks marked **Done** in `03-task-breakdown/EXECUTION_PLAN.md` |

## Agent 05 — inputs & outputs

| | Path |
|---|------|
| **In** | `01-requirements-to-prd/ACTIVE.md`, `PRD-*.md`, `02-prd-to-architecture/ARCHITECTURE.md`, `03-task-breakdown/EXECUTION_PLAN.md`, `lib/` (optional), `UI_SPEC-*.md` |
| **Out** | `05-validation/VALIDATION_REPORT.md` |

## Agent 06 — inputs & outputs

| | Path |
|---|------|
| **In** | `01-requirements-to-prd/ACTIVE.md`, `PRD-*.md`, `02-prd-to-architecture/ARCHITECTURE.md`, `03-task-breakdown/EXECUTION_PLAN.md`, `lib/`, optional `05-validation/VALIDATION_REPORT.md`, `UI_SPEC-*.md` |
| **Out** | `TEST_PLAN-<basename>.md` (per PRD, persistent), `REGRESSION.md`, `test/` |

## Agent 12 — inputs & outputs

| | Path |
|---|------|
| **In** | All `01…/PRD-*.md`, all `06…/TEST_PLAN-*.md`, `REGRESSION.md`, `ARCHITECTURE.md`, `EXECUTION_PLAN.md`, `lib/`, `test/` (read-only on code) |
| **Out** | `12…/PRD.md`, `TEST_PLAN.md`, `MERGE_REPORT.md`, `APPLICATION_HEALTH_REPORT.md` |

Does **not** delete per-PRD files from **01** / **06**. Basename pairing: `PRD-foo.md` ↔ `TEST_PLAN-foo.md`.

## Agent 07 — inputs & outputs

| | Path |
|---|------|
| **In** | `05-validation/VALIDATION_REPORT.md`, `06-automated-testing/REGRESSION.md`, `02-prd-to-architecture/ARCHITECTURE.md`, optional `12…/APPLICATION_HEALTH_REPORT.md`, `pubspec.yaml`, `lib/`, `firebase.json` (if used) |
| **Out** | `07-deployment/DEPLOYMENT.md`, `07-deployment/firestore-rules-state.json`; artifacts under `build/` |

**Default `run 07`:** debug Android + install; Firestore rules **only if agent 04 marked pending or file hash changed**; **no Apple** unless **`run 07 apple`** or **`-IncludeApple`**.

Does **not** edit `lib/` or `test/`. Agent **04** runs `mark-firestore-rules-pending.ps1` after changing `firestore.rules`.

## Agent 08 — inputs & outputs

| | Path |
|---|------|
| **In** | `Feedback/`, `07-deployment/DEPLOYMENT.md`, `PRD-*.md`, `05-validation/`, `06-automated-testing/`, `02…/ARCHITECTURE.md`, `03…/EXECUTION_PLAN.md` |
| **Out** | `08-feedback-iteration/FEEDBACK_REPORT-<id>.md`, `ITERATION_BACKLOG.md` |

Opt-in after release; does not edit code. Chains: **`run 07 to 08`**.

## Agent 09A — inputs & outputs

| | Path |
|---|------|
| **In** | `PRD-*.md`, `UI_SPEC-*.md`, `ARCHITECTURE.md`, `EXECUTION_PLAN.md`, `lib/` |
| **Out** | `09a-behavioral-flow-modeling/RUNTIME_STEPS.md`, `RUNTIME_JOURNEYS.md` |

Weekly journey model; does not run device tests.

## Agent 09B — inputs & outputs

| | Path |
|---|------|
| **In** | `09a-behavioral-flow-modeling/` model, `05-validation/`, `06-automated-testing/`, `lib/` |
| **Out** | `09b-behavioral-flow-testing/BEHAVIORAL_FLOW_TEST_REPORT.md`; updates journey **Last result** only |

Weekly behavioral flow testing on device; independent of **09A** schedule.

## Agent 10 — inputs & outputs (independent)

| | Path |
|---|------|
| **In** | Git repo, `Document/03…` through `09b…`, optional `08…`, `12…` |
| **Out** | `10-workspace-sync/WORKSPACE_SYNC_REPORT.md` |

Not in daily **00–06**. User runs **`run 10`** when they want git sync + continuity.

## Agent 11 — inputs & outputs (independent)

| | Path |
|---|------|
| **In** | Git repo, `EXECUTION_PLAN.md`, optional `10-workspace-sync/` report |
| **Out** | `11-repository-check-in/REPOSITORY_CHECKIN_REPORT.md` |

User runs **`run 11`** to commit/push — not required after **04**.

See **[Agent/README.md](../Agent/README.md)** for Cursor stubs (`deployment`, `feedback-iteration`, `behavioral-flow-modeling`, `behavioral-flow-testing`, `workspace-sync`, `repository-check-in`, `doc-consolidation-health`).
