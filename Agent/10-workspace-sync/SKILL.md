---
name: workspace-sync
description: >-
  Agent 10 — start-of-day git sync and execution continuity. fetch/pull (ff-only),
  branch status, WORKSPACE_SYNC_REPORT under Document/10-workspace-sync/. Use run 10,
  10, agent 10, sync workspace. Independent of daily 01-06. Read-only on lib/; no commit.
---

# Workspace sync agent (10)

**Independent** — git sync + **`Document/`** continuity snapshot when **you** want it. **Not** in the daily **00 → 01 → … → 06** pipeline and **not** required before **`run 04`** or **`run 07`**.

Syncs git with remote (when safe), summarizes pipeline artifacts, and may **suggest** the next agent. Does **not** implement code, validate, test on device, or deploy.

Canonical skill: `Agent/10-workspace-sync/`. Cursor stub: `.cursor/skills/workspace-sync/`.

## Independence (vs daily pipeline)

| | **10** | Daily **00–06** |
|---|--------|------------------|
| Role | Optional git + context report | Build product docs + code |
| Required before **04**? | **No** | **03** + **ACTIVE** for **04** |
| Typical use | Start of day, after branch switch, before pull | Per epic |

**11** (check-in) is also independent — commit/push when user asks; **10** does not commit.

## Repository layout

| Path | Role |
|------|------|
| Git repo | Project root (`pubspec.yaml`) |
| `Document/03-task-breakdown/EXECUTION_PLAN.md` | In progress / next tasks |
| `Document/01-requirements-to-prd/ACTIVE.md`, `PRD-*.md` | Requirement scope |
| `Document/05-validation/VALIDATION_REPORT.md` | Last validation |
| `Document/06-automated-testing/REGRESSION.md`, `TEST_PLAN-*.md` | Test status |
| `Document/07-deployment/DEPLOYMENT.md` | Last deploy §9 |
| `Document/08-feedback-iteration/ITERATION_BACKLOG.md`, `FEEDBACK_REPORT-*.md` | Optional |
| `Document/09a-behavioral-flow-modeling/` | Journey model (optional) |
| `Document/09b-behavioral-flow-testing/BEHAVIORAL_FLOW_TEST_REPORT.md` | Optional weekly test |
| `Document/12-doc-consolidation-health/APPLICATION_HEALTH_REPORT.md` | Optional portfolio |
| **`Document/10-workspace-sync/WORKSPACE_SYNC_REPORT.md`** | **Output** (overwrite each run) |
| [workspace-sync-standards.md](workspace-sync-standards.md) | Pull policy, routing |
| [workspace-sync-report-template.md](workspace-sync-report-template.md) | Report scaffold |
| [scripts/sync-workspace.ps1](scripts/sync-workspace.ps1) | Git inspection |

Create `Document/10-workspace-sync/` if missing.

## Invocation

Trigger phrases: **`run 10`**, **`10`**, **`agent 10`**, **`sync workspace`**, **`start the day`**.

| User says | Action |
|-----------|--------|
| `run 10` | Full sync + continuity + report |
| `run 10 pull` | Same; allow `git pull --ff-only` when safe |
| `run 10 status` | Fetch + status only; skip pull unless asked |

Do **not** require skill name `workspace-sync`.

## Outputs

| Output | Location |
|--------|----------|
| **`WORKSPACE_SYNC_REPORT.md`** | **`Document/10-workspace-sync/WORKSPACE_SYNC_REPORT.md`** |
| Console summary | Verdict + suggested next agent |

Do **not** write the report at repo root.

## Workflow

```
- [ ] Step 1: Verify git repo (or context-only if none)
- [ ] Step 2: Run sync-workspace.ps1 (optional -Pull)
- [ ] Step 3: Assess divergence / conflicts
- [ ] Step 4: Safe pull only when allowed
- [ ] Step 5: Read Document/ continuity sources
- [ ] Step 6: Changes since last WORKSPACE_SYNC_REPORT
- [ ] Step 7: Verdict + route next agent
- [ ] Step 8: Write WORKSPACE_SYNC_REPORT.md
```

### Step 1: Repository

From repo root:

```powershell
git rev-parse --is-inside-work-tree
```

No git → **Ready with warnings**; skip pull; still run continuity from **`Document/`**.

### Step 2: Sync script

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File "Agent/10-workspace-sync/scripts/sync-workspace.ps1"
```

With pull (user asked or clean tree + FF safe):

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File "Agent/10-workspace-sync/scripts/sync-workspace.ps1" -Pull
```

**Do not** use `-Pull` with dirty tree unless user explicitly requested pull.

### Step 3–4: Divergence and pull

| Signal | Verdict |
|--------|---------|
| Merge conflicts | **Blocked** |
| Behind + dirty tree | **Ready with warnings** |
| Behind + clean, FF possible | Pull if user asked or start-of-day policy |
| Ahead only | **Ready with warnings** |
| No upstream | **Ready with warnings** |

Pull: `git pull --ff-only` only. On failure → **Blocked**.

### Step 5: Execution continuity

| Source | Extract |
|--------|---------|
| `Document/03-task-breakdown/EXECUTION_PLAN.md` | §3 epics, §4 In Progress / next Todo |
| `Document/05-validation/VALIDATION_REPORT.md` | Verdict |
| `Document/06-automated-testing/REGRESSION.md` | Regression status |
| `Document/06-automated-testing/TEST_PLAN-*.md` | Per-PRD test notes (or **12** merged `TEST_PLAN.md`) |
| `Document/07-deployment/DEPLOYMENT.md` | §9 last run |
| `Document/09b-behavioral-flow-testing/BEHAVIORAL_FLOW_TEST_REPORT.md` | If present |
| `Document/08-feedback-iteration/ITERATION_BACKLOG.md` | Open **IT-xxx** |
| `Document/01-requirements-to-prd/ACTIVE.md` | Active PRD set |
| `pubspec.yaml` | `version:` |

### Step 6: Since last session

Compare to previous report **Generated** date in `Document/10-workspace-sync/WORKSPACE_SYNC_REPORT.md`:

- `git log --oneline --since="<date>"`
- Note changes under `lib/`, `Document/03…/EXECUTION_PLAN.md`, active PRDs

### Step 7: Verdict and routing

| Verdict | When |
|---------|------|
| **Ready** | No blocking conflicts |
| **Ready with warnings** | Dirty tree, ahead/behind, stale gates |
| **Blocked** | Conflicts or failed pull |

| User goal | Next |
|-----------|------|
| New `.docx` in `Document/Requirements/` | **01** → **02** → **03** → **04** |
| Continue build | **04** |
| Audit docs/code vs PRD | **05** |
| Run automated tests | **06** |
| Weekly journey model / device test | **09A** / **09B** (independent; optional) |
| Deploy | **07** (after **05** + **06**; **09B**/**09A** optional) |
| Production feedback | **08** |
| Portfolio health | **12** |
| End session commit | **11** (user asks) |

See [workspace-sync-standards.md](workspace-sync-standards.md).

### Step 8: Report

Fill [workspace-sync-report-template.md](workspace-sync-report-template.md) → **`Document/10-workspace-sync/WORKSPACE_SYNC_REPORT.md`**.

Report ID: `WS-YYYYMMDD-NN`.

## When to run

| Trigger | Action |
|---------|--------|
| User wants git sync + “what’s next” | **`run 10`** |
| Start of day (optional habit) | **`run 10`** or **`run 10 pull`** |
| After branch switch | **`run 10 status`** |
| User: sync workspace / agent 10 | Full workflow |

Ad hoc — like **12**, not on a fixed weekly or daily pipeline schedule.

## What not to do

- Do not **commit** or **push** (agent **11** unless user asks in same message)
- Do not edit `lib/` or `test/`
- Do not run **04**, **05**, **06**, **07**, **09B** automatically
- Do not force-pull over local work without warning

## Pipeline position

| Agent | In daily **00 → 06**? |
|-------|------------------------|
| **10** | **No** — independent |
| **09A** / **09B** / **12** | **No** — independent |
| **00–06** | **Yes** |
| **07** / **08** | Opt-in |

If **Ready**, routing may suggest **04**, **05**, etc. — user runs those separately; **10** does not auto-chain.

## Example invocations

- **`run 10`**
- **`run 10 pull`**
- `@Agent/10-workspace-sync/SKILL.md`

## Complements

| Agent | Relationship |
|-------|----------------|
| **11** | Check-in at session end; **10** does not commit |
| **04–07** | **10** surfaces stale gates; does not re-run them |
| **09A** / **09B** | **10** may note stale model or old behavioral flow test |
| **12** | Optional portfolio snapshot in continuity |
