---
name: automated-testing
description: >-
  Agent 06 — writes test/ code and per-PRD TEST_PLAN-<basename>.md plus
  REGRESSION.md. Use run 06, 06, run 05 to 06, run 06 payments, regression only,
  or run 06 to 07. Agent 12 merges plans later for health — does not replace 06.
---

# Automated testing agent (06)

**Writes test code** and **per-requirement test plans**. Each **`TEST_PLAN-<basename>.md`** stays when you add new requirements — agent **12** merges them later for portfolio health; **06** still owns day-to-day tests.

Canonical skill: `Agent/06-automated-testing/`. Cursor stub: `.cursor/skills/automated-testing/`.

## Repository layout

| Path | Contents |
|------|----------|
| `Document/01-requirements-to-prd/ACTIVE.md` | PRD(s) in scope |
| `PRD-<basename>.md`, `UI_SPEC-<basename>.md` | Coverage targets |
| `Document/02-prd-to-architecture/ARCHITECTURE.md` | What to test |
| `Document/03-task-breakdown/EXECUTION_PLAN.md` | **Done** tasks |
| `Document/05-validation/VALIDATION_REPORT.md` | Optional gaps |
| **`Document/06-automated-testing/TEST_PLAN-<basename>.md`** | **One plan per PRD** |
| **`Document/06-automated-testing/REGRESSION.md`** | App-wide **REG-*** suite |
| **`test/`**, **`integration_test/`** | **Output** — test source (repo root) |

Create `Document/06-automated-testing/` if missing.

## Invocation

Trigger phrases: **`run 06`**, **`06`**, **`agent 06`**, **`generate tests`**, **`continue 06`**.

| User says | Scope |
|-----------|--------|
| `run 06` | One epic → tests + **TEST_PLAN-<basename>.md** for each PRD touched; update **REGRESSION.md** if needed |
| `run 06 payments` | **`TEST_PLAN-payments.md`** + related tests only |
| `run 05 to 06` | Continue from agent 05 in same session |
| `regression only` | **REGRESSION.md** + REG-* tests + run suite |
| `continue 06` | Next gaps from existing plans |

Do **not** require skill name `automated-testing`.

If no `lib/` code: update **TEST_PLAN-<basename>.md** (planned coverage only); tell user to **`run 04`** before generating test files.

## Inputs

| Location | Contents |
|----------|----------|
| `Document/01-requirements-to-prd/ACTIVE.md` | Required — scope |
| `PRD-<basename>.md` | Per plan |
| `Document/02-prd-to-architecture/ARCHITECTURE.md` | Required |
| `Document/03-task-breakdown/EXECUTION_PLAN.md` | Done tasks |
| `UI_SPEC-<basename>.md` | UI / widget tests |
| `Document/05-validation/VALIDATION_REPORT.md` | Optional |
| `lib/`, existing `test/` | Code under test |
| [testing-standards.md](testing-standards.md) | Patterns |
| [automated-testing-standards.md](automated-testing-standards.md) | Multi-plan rules |
| [test-plan-template.md](test-plan-template.md) | Per-PRD plan |
| [regression-template.md](regression-template.md) | **REGRESSION.md** |

## Output

| Output | Location |
|--------|----------|
| Per-PRD plan | `Document/06-automated-testing/TEST_PLAN-<basename>.md` |
| Regression | `Document/06-automated-testing/REGRESSION.md` |
| Tests | `test/`, `integration_test/` |
| Dev deps | `pubspec.yaml` when missing |

**Do not overwrite** other `TEST_PLAN-*.md` files when processing a new basename.

## Workflow

```
- [ ] Step 0: Resolve PRD basename(s) from ACTIVE or user command; check lib/
- [ ] Step 1: Assess existing tests and Done tasks
- [ ] Step 2: Coverage matrix per PRD (FR → test layer)
- [ ] Step 3: Verify pubspec dev_dependencies
- [ ] Step 4–6: Generate unit / widget / integration tests
- [ ] Step 7: Update REGRESSION.md
- [ ] Step 8: Run flutter analyze / test; fix test code only
- [ ] Step 9: Write TEST_PLAN-<basename>.md (each in scope)
- [ ] Step 10: Next agent — opt-in only
```

### Step 0: Scope

Read **ACTIVE.md** (same rules as agents **02–05**) unless user named basenames or an epic.

### Step 4–6: Generate tests

Implement tests for in-scope **Done** code. Production bugs → report; route to agent **04**.

### Step 7: Regression

Write or update **`REGRESSION.md`** from [regression-template.md](regression-template.md). Document **REG-*** required before release.

### Step 8: Run

```powershell
flutter analyze
flutter test
```

Fix **test** failures here. Record last run in **REGRESSION.md** and affected **TEST_PLAN-<basename>.md** §1.

### Step 9: Write plans

For each **basename** in scope, write **`TEST_PLAN-<basename>.md`** from [test-plan-template.md](test-plan-template.md) — Must **FR-*** from **`PRD-<basename>.md`** only.

### Step 10: Next agents (opt-in)

| User asked | Action |
|------------|--------|
| **`run 06 to 07`** | Agent **07** — `Document/07-deployment/DEPLOYMENT.md` |
| Re-validate | Agent **05** |

**Default: stop.** Agent **05** does not auto-run **06**.

## Agent 12 (relationship)

| Agent | Role |
|-------|------|
| **06** | Creates/updates **`TEST_PLAN-<basename>.md`**, **`REGRESSION.md`**, and **`test/`** |
| **12** | **Reads** all `TEST_PLAN-*.md`, merges into `12-doc-consolidation-health/TEST_PLAN.md`, health report — **does not replace 06** |

Run **`run 12`** weekly or before release for portfolio view; run **`run 06`** after each epic or when adding tests.

## What not to do

- Do not delete other `TEST_PLAN-*.md` files
- Do not delete production code to fix tests
- Do not write merged `TEST_PLAN.md` in folder **12** (that is agent **12**)
- Do not run git commit unless the user asks

## Pipeline position

| Step | Agent | Output |
|------|-------|--------|
| 5 | `05-validation` | `VALIDATION_REPORT.md` |
| 6 | **This agent** | `TEST_PLAN-<basename>.md`, `REGRESSION.md`, `test/` |
| 12 | `12-doc-consolidation-health` | Merged plans + health (optional, independent) |

See [Agent/README.md](../README.md).
