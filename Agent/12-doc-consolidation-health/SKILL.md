---
name: doc-consolidation-health
description: >-
  Agent 12 — doc consolidation and health report. Merges all PRD-*.md and
  TEST_PLAN-*.md, audits docs and code (read-only), writes APPLICATION_HEALTH_REPORT.
  Use for run 12, run 12 health, weekly portfolio check. Never updates lib/ or test/.
---

# Doc consolidation & health report (12)

**Independent** agent — not required in the daily **01 → 06** flow. Typical use: **weekly** or before a major release.

1. **Merge** all requirement and test-plan documents.  
2. **Health audit** using merged docs + architecture + plan + **code** (read-only).  
3. **Report** what is in line or not across requirements and tests.

Canonical skill: `Agent/12-doc-consolidation-health/`. Cursor stub: `.cursor/skills/doc-consolidation-health/`.

## Repository layout

| Path | Role |
|------|------|
| `Document/01-requirements-to-prd/PRD-*.md` | Merge sources (kept) |
| `Document/06-automated-testing/TEST_PLAN-*.md` | Merge sources (kept) |
| `Document/06-automated-testing/REGRESSION.md` | Reference in health (not replaced) |
| `Document/02-prd-to-architecture/ARCHITECTURE.md` | Health input |
| `Document/03-task-breakdown/EXECUTION_PLAN.md` | Health input |
| `lib/`, `test/` | Health input — **read only** |
| **`Document/12-doc-consolidation-health/`** | **Outputs** (below) |

## Invocation

| User says | Action |
|-----------|--------|
| **`run 12`** | Merge PRD + merge test plans + health report (default) |
| **`run 12 merge`** | Merge only → `PRD.md`, `TEST_PLAN.md`, `MERGE_REPORT.md` |
| **`run 12 health`** | Health only — requires fresh merged files in `12-doc-consolidation-health/` |
| **`run 12 all`** | Same as **`run 12`** |

Do **not** require skill name `doc-consolidation-health`.

## Inputs

| Location | Contents |
|----------|----------|
| `Document/01-requirements-to-prd/PRD-*.md` | All per-requirement PRDs (≥ 1) |
| `Document/06-automated-testing/TEST_PLAN-*.md` | All per-requirement test plans (0+ ) |
| `Document/06-automated-testing/REGRESSION.md` | Optional |
| `Document/02-prd-to-architecture/ARCHITECTURE.md` | Required for full health |
| `Document/03-task-breakdown/EXECUTION_PLAN.md` | Required for full health |
| `lib/`, `test/`, `pubspec.yaml` | Code audit — **never modify** |
| [consolidation-standards.md](consolidation-standards.md) | Merge rules |
| [health-standards.md](health-standards.md) | Audit rules |
| Templates in this folder | Report structures |

**Not an input:** `ACTIVE.md` (agent **01**). **12** considers **all** `PRD-*.md` / `TEST_PLAN-*.md` unless the user lists specific basenames.

**Alignment with 01 / 06:** [alignment-with-01-06.md](alignment-with-01-06.md) — same **`<basename>`** for `PRD-<basename>.md` (01) and `TEST_PLAN-<basename>.md` (06).

## Outputs

| File | Location |
|------|----------|
| Merged PRD | `Document/12-doc-consolidation-health/PRD.md` |
| Merged test plan | `Document/12-doc-consolidation-health/TEST_PLAN.md` |
| Merge log | `Document/12-doc-consolidation-health/MERGE_REPORT.md` |
| Health report | `Document/12-doc-consolidation-health/APPLICATION_HEALTH_REPORT.md` |

Overwrite these four files each full **`run 12`**. **Do not** delete or edit source `PRD-*.md`, `TEST_PLAN-*.md`, or application code.

## Workflow

```
- [ ] Step 0: Discover PRD-*.md and TEST_PLAN-*.md (user list or all)
- [ ] Step 1: Merge PRDs → PRD.md
- [ ] Step 2: Merge test plans → TEST_PLAN.md
- [ ] Step 3: Write MERGE_REPORT.md
- [ ] Step 4: Health audit (merged PRD + TEST_PLAN vs arch, plan, code, tests)
- [ ] Step 5: Optional flutter analyze / test (record only)
- [ ] Step 6: Write APPLICATION_HEALTH_REPORT.md
- [ ] Step 7: Summarize; suggest agents 01–06 — do not auto-run them
```

Skip steps 4–6 if user said **`run 12 merge`** only.

### Step 1–2: Merge

Follow [consolidation-standards.md](consolidation-standards.md). Use [prd-template.md](../01-requirements-to-prd/prd-template.md) for merged **PRD.md** body and [consolidated-test-plan-template.md](consolidated-test-plan-template.md) for merged **TEST_PLAN.md**.

### Step 4: Health audit

Use **only** merged `PRD.md` and `TEST_PLAN.md` as requirement/test checklists. Cross-check:

| Check | Against |
|-------|---------|
| Must **FR-*** / **R-*** | **ARCHITECTURE**, **EXECUTION_PLAN**, **`lib/`** |
| Merged test rows / **REG-*** | **`test/`**, **REGRESSION.md** |

See [health-standards.md](health-standards.md). Status per row: **In line** / **Partial** / **Not in line** / **N/A**.

### Step 5: Build / test (optional)

When `pubspec.yaml` exists:

```powershell
flutter analyze
flutter test
```

Record results in health report §9 — fix nothing in this agent.

### Step 6: Health report

Write [application-health-report-template.md](application-health-report-template.md) → **`APPLICATION_HEALTH_REPORT.md`**.

## What not to do

- **Never** write or edit `lib/`, `test/`, `integration_test/`, or `pubspec.yaml` dependencies for app code
- **Never** delete `PRD-*.md` or `TEST_PLAN-*.md`
- **Never** write or update **ACTIVE.md**
- **Never** require **12** before **02**–**06**
- **Never** auto-run agents **04**, **05**, **06** unless the user asks
- **Never** run git commit unless the user asks

## Pipeline position

| Agent | Role |
|-------|------|
| **01** | Per-requirement `PRD-*.md` |
| **06** | Per-requirement `TEST_PLAN-*.md` + `REGRESSION.md` |
| **12** | **Optional** portfolio merge + health (this agent) |
| **02–05** | Daily build path uses **ACTIVE** + separate docs |

To use merged **PRD.md** for **`run 02`**, user adds `Document/12-doc-consolidation-health/PRD.md` to **ACTIVE** (or asks agent **01**).

See [Agent/README.md](../README.md).
