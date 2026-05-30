# Agent — delivery pipeline kit

> **Pipeline index:** this folder. **Generated docs:** [`Document/`](../Document/). **User guide:** [`Document/README.md`](../Document/README.md).

Canonical agent definitions: `SKILL.md`, standards, templates, and scripts. Cursor uses **thin stubs** in [`.cursor/skills/`](../.cursor/skills/) (Option B — edit agents in `Agent/` only).

## Where files live

| Path | Purpose |
|------|---------|
| **`Agent/`** | Agent kit — definitions only |
| **`Document/<agent-folder>/`** | Generated docs per agent |
| **`lib/`**, **`test/`** | App code (**04**) and tests (**06**) at repo root |

## Index (agents 00–08 + 09A + 09B + 10–12)

| Agent | Folder | Primary output |
|-------|--------|----------------|
| **00** | [00-document-structure](00-document-structure/) | `Document/` tree, `Document/README.md` |
| **01** | [01-requirements-to-prd](01-requirements-to-prd/) | `PRD-<basename>.md`, `UI_SPEC-*.md`, **`ACTIVE.md`** |
| **12** | [12-doc-consolidation-health](12-doc-consolidation-health/) | Merged `PRD.md`, `TEST_PLAN.md`, `APPLICATION_HEALTH_REPORT.md` (weekly, independent) |
| **02** | [02-prd-to-architecture](02-prd-to-architecture/) | `ARCHITECTURE.md` |
| **03** | [03-task-breakdown](03-task-breakdown/) | `EXECUTION_PLAN.md` |
| **04** | [04-code-generation](04-code-generation/) | `lib/`, `test/`; updates plan |
| **05** | [05-validation](05-validation/) | `VALIDATION_REPORT.md` |
| **06** | [06-automated-testing](06-automated-testing/) | `TEST_PLAN-<basename>.md`, `REGRESSION.md`; `test/` |
| **07** | [07-deployment](07-deployment/) | **`DEPLOYMENT.md`** in `Document/07-deployment/` |
| **08** | [08-feedback-iteration](08-feedback-iteration/) | **`FEEDBACK_REPORT-*.md`**, **`ITERATION_BACKLOG.md`** |
| **09A** | [09a-behavioral-flow-modeling](09a-behavioral-flow-modeling/) | **`RUNTIME_STEPS.md`**, **`RUNTIME_JOURNEYS.md`** (weekly, independent) |
| **09B** | [09b-behavioral-flow-testing](09b-behavioral-flow-testing/) | **`BEHAVIORAL_FLOW_TEST_REPORT.md`** (weekly, independent) |
| **10** | [10-workspace-sync](10-workspace-sync/) | **`WORKSPACE_SYNC_REPORT.md`** (independent) |
| **11** | [11-repository-check-in](11-repository-check-in/) | Check-in report (independent; commit when user asks) |

## Independent agents (not in daily 00–06)

Not required before **04**, **07**, or each other. User invokes explicitly.

| Agent | Say | Focus |
|-------|-----|--------|
| **10** | **`run 10`** / **`run 10 pull`** | Git sync + **`Document/`** continuity |
| **09A** | **`run 09a`** / **`run 09a weekly`** | Journey **model** |
| **09B** | **`run 09b`** / **`run 09b weekly`** | Journey **testing** on device |
| **12** | **`run 12`** | Doc merge + portfolio **health** |
| **11** | **`run 11`** | Check-in / commit / push (when user asks) |

## Weekly journey stability (09A + 09B)

Not in the daily **01 → 06** path. Not required before **07** unless you gate release on them.

**09B** and **09A** are siblings (like **12**): run both weekly for user-journey stability; order is flexible. Bootstrap once with **`run 09a`** if model files are missing. Chain only when asked: **`run 09a to 09b`**.

## Agent 12 — doc consolidation & health report

| | |
|--|--|
| **`run 12`** | Merge all `PRD-*.md` + all `TEST_PLAN-*.md` → health audit (reads **`lib/`**, never writes code) |
| **`run 12 merge`** | Merge only |
| **`run 12 health`** | Health report only (needs merged files) |

| | Path |
|---|------|
| **In** | All `PRD-*.md`, all `TEST_PLAN-*.md`, `ARCHITECTURE.md`, `EXECUTION_PLAN.md`, `lib/`, `test/` |
| **Out** | `Document/12-doc-consolidation-health/PRD.md`, `TEST_PLAN.md`, `MERGE_REPORT.md`, `APPLICATION_HEALTH_REPORT.md` |

## Agent 09A — behavioral flow modeling

| | Path |
|---|------|
| **In** | `PRD-*.md`, `UI_SPEC-*.md`, `ARCHITECTURE.md`, `EXECUTION_PLAN.md`, `lib/` |
| **Out** | `Document/09a-behavioral-flow-modeling/RUNTIME_STEPS.md`, `RUNTIME_JOURNEYS.md` |

Does not run device tests. Does not auto-chain to **09B**.

## Agent 09B — behavioral flow testing

| | Path |
|---|------|
| **In** | `Document/09a-behavioral-flow-modeling/` (read model), `05-validation/`, `06-automated-testing/`, `lib/` |
| **Out** | `Document/09b-behavioral-flow-testing/BEHAVIORAL_FLOW_TEST_REPORT.md` |

Requires **`flutter test`** green (**06**). Does not redefine steps/journeys (**09A**).

## Agent 10 — workspace sync

| | Path |
|---|------|
| **In** | Git repo, `Document/03…` through `09b…`, optional **08** / **12** |
| **Out** | `Document/10-workspace-sync/WORKSPACE_SYNC_REPORT.md` |

Independent — git + context only; does not commit or auto-run **04**.

## Agent 11 — repository check-in

| | Path |
|---|------|
| **In** | Git repo, `Document/03…/EXECUTION_PLAN.md`, optional **10** workspace report |
| **Out** | `Document/11-repository-check-in/REPOSITORY_CHECKIN_REPORT.md` |

Independent — commit/push only when user asks; does not pull (**10**) or auto-run after **04**.

## How to invoke (daily 00–08 + independent)

| Agent | Say | Also provide |
|-------|-----|----------------|
| **00** | `run 00` | After copying `Agent/` + `.cursor/` |
| **01** | `run 01` | `.docx` filename |
| **02** | `run 02` | **ACTIVE** or named PRDs |
| **03** | `run 03` | **`ARCHITECTURE.md`** |
| **04** | `run 04` | **`EXECUTION_PLAN`** + **ACTIVE** |
| **05** | `run 05` | Docs + optional `lib/` |
| **06** | `run 06` | **`lib/`** for test files; `run 06 payments`, `regression only` |
| **07** | `run 07` | Android + Firebase (default); **`run 07 apple`** for Apple (opt-in) |
| **08** | `run 08` | After deploy or on schedule; **`run 07 to 08`**; inputs in **`Document/Feedback/`** |
| **09A** | `run 09a` / `run 09a weekly` | Weekly model refresh; optional `delta` / `crash` |
| **09B** | `run 09b` / `run 09b weekly` | Weekly device QA; optional **`run 09a to 09b`** chain |
| **10** | `run 10` / `run 10 pull` | Independent; git sync + continuity |
| **11** | `run 11` | Independent; commit when user asks |
| **12** | `run 12` | Weekly portfolio health |

### Agent 08 — inputs & outputs

| | Path |
|---|------|
| **In** | `Document/Feedback/`, `Document/07-deployment/DEPLOYMENT.md`, `PRD-*.md`, `VALIDATION_REPORT.md`, `REGRESSION.md`, `TEST_PLAN-*.md`, `EXECUTION_PLAN.md`, `ARCHITECTURE.md` |
| **Out** | `Document/08-feedback-iteration/FEEDBACK_REPORT-<id>.md`, `ITERATION_BACKLOG.md` |

Report only — routes **`IT-xxx`** to agents **01–07** / **09B** / **09A**; does not edit code or PRDs.

### Agent 06 — inputs & outputs

| | Path |
|---|------|
| **In** | `ACTIVE.md`, `PRD-*.md`, `ARCHITECTURE.md`, `EXECUTION_PLAN.md`, `lib/`, optional `VALIDATION_REPORT.md`, `UI_SPEC-*.md` |
| **Out** | `TEST_PLAN-<basename>.md` (per PRD, kept), `REGRESSION.md`, `test/` |

Portfolio merge → **`run 12`** (reads all `TEST_PLAN-*.md`; does not replace **06**).

### Agent 07 — inputs & outputs

| | Path |
|---|------|
| **In** | `VALIDATION_REPORT.md`, `REGRESSION.md`, `ARCHITECTURE.md`, optional `EXECUTION_PLAN.md`, `APPLICATION_HEALTH_REPORT.md` (12), optional runtime docs (09B/09A), `pubspec.yaml`, `lib/` |
| **Out** | `DEPLOYMENT.md`, `firestore-rules-state.json`, build artifacts under `build/`, optional CI workflows |

Does **not** modify `lib/` or `test/`. **Apple builds opt-in** (not default `run 07`). Firestore rules: **deploy only if 04 marked pending, hash changed, or first time** (`firestore-rules-state.json`). **09B**/**09A** are **optional** deploy gates (weekly cadence recommended).

## Flow

```
Daily:  00 → 01 → 02 → 03 → 04 → 05 → 06 → 07 (when releasing)

After release (optional):  run 08

Independent (user asks):  run 10  |  run 09a + run 09b  |  run 12  |  run 11
```

**07** and **08** are opt-in. **10**, **09A**, **09B**, **11**, and **12** are **not** in the daily critical path.

## Copy into a Flutter project

1. Copy **`Agent/`**.
2. Copy **`.cursor/skills/`** stubs:
   - `document-structure`, `requirements-to-prd`, `prd-to-architecture`, `task-breakdown`, `code-generation`, `validation`, `automated-testing` (06), `deployment` (07), `feedback-iteration` (08), `behavioral-flow-modeling` (09A), `behavioral-flow-testing` (09B), `workspace-sync` (10), `repository-check-in` (11), `doc-consolidation-health` (12)
3. **`run 00`** → **`run 01`** … **`run 06`**; **`run 07`** when deploying; **`run 08`** after release. Independent when needed: **`run 10`**, **`run 09a`** + **`run 09b`**, **`run 12`**, **`run 11`**.
