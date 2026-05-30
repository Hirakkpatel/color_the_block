# Automated testing standards (Agent 06)

## Scope

- Test **code** lives at repo root: **`test/`**, **`integration_test/`**.
- Test **plans** live under **`Document/06-automated-testing/`**.

## Test plan files (per requirement)

| File | When |
|------|------|
| **`TEST_PLAN-<basename>.md`** | One per **`PRD-<basename>.md`** — **same `<basename>` as agent 01** (`brief.docx` → `PRD-brief.md` → `TEST_PLAN-brief.md`). Agent **12** merges all `TEST_PLAN-*.md` for health. |
| **`REGRESSION.md`** | One app-wide regression suite (REG-*) — shared across PRDs |

**Do not overwrite** a different `TEST_PLAN-*.md` when processing another requirement.

When updating the **same** PRD: refresh only **`TEST_PLAN-<basename>.md`** for that basename; bump version / last-updated.

## Required inputs

| Input | Path |
|-------|------|
| **ACTIVE** | `Document/01-requirements-to-prd/ACTIVE.md` |
| PRD(s) | `PRD-<basename>.md` per scope |
| Architecture | `Document/02-prd-to-architecture/ARCHITECTURE.md` |
| Execution plan | `Document/03-task-breakdown/EXECUTION_PLAN.md` |
| Code | `lib/` (for generating test files) |

Optional: `UI_SPEC-<basename>.md`, `VALIDATION_REPORT.md`.

If no `lib/`, write or update **TEST_PLAN-<basename>.md** (planned coverage only) for PRDs in scope.

## Outputs

| Output | Location |
|--------|----------|
| Per-PRD plan | `Document/06-automated-testing/TEST_PLAN-<basename>.md` |
| Regression | `Document/06-automated-testing/REGRESSION.md` |
| Test source | `test/`, `integration_test/` |
| Dependencies | `pubspec.yaml` dev_dependencies |

## Session scope

| User says | Scope |
|-----------|--------|
| `run 06` | Default: one epic → update **TEST_PLAN-<basename>.md** for each PRD with FRs in that epic; touch **REGRESSION.md** if REG items change |
| `run 06 payments` | Only **`TEST_PLAN-payments.md`** (+ its PRD/UI_SPEC) |
| `run 05 to 06` | Continue from validation scope |
| `regression only` | **REGRESSION.md** only |

## Why per-PRD plans

- A test plan documents coverage for **that requirement** — it stays valid when you add new `.docx` files.
- New requirement → new **`PRD-foo.md`** → new **`TEST_PLAN-foo.md`**; older **`TEST_PLAN-*.md`** files remain.
- **`REGRESSION.md`** holds cross-PRD release checks (one place before ship).

## Agent 12

Agent **12** merges all **`TEST_PLAN-*.md`** into **`Document/12-doc-consolidation-health/TEST_PLAN.md`** for health reports. **06** still maintains per-PRD plans and **`REGRESSION.md`**; **12** does not delete sources.

## Chaining

- **Default:** stop after tests + plan updates.
- **`run 06 to 07`** — agent **07** (when aligned).

## What not to do

- Do not delete other `TEST_PLAN-*.md` files when adding a new requirement
- Do not delete production code to fix tests
