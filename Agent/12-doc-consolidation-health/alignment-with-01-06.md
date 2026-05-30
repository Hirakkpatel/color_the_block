# Alignment with agents 01 and 06 (Agent 12)

## Basename rule (must match)

| Agent | Output | Naming |
|-------|--------|--------|
| **01** | `Document/01-requirements-to-prd/PRD-<basename>.md` | `<basename>` = `.docx` filename without extension |
| **06** | `Document/06-automated-testing/TEST_PLAN-<basename>.md` | **Same `<basename>`** as paired `PRD-<basename>.md` |
| **12** | Merges by glob | Pairs `PRD-foo.md` ↔ `TEST_PLAN-foo.md` |

Example: `brief.docx` → `PRD-brief.md` → (after **`run 06`**) `TEST_PLAN-brief.md`.

## What agent 12 reads (from 01 / 06)

| Source folder | Pattern | Agent 12 action |
|---------------|---------|-----------------|
| `01-requirements-to-prd/` | `PRD-*.md` | Merge → `12-doc-consolidation-health/PRD.md` |
| `06-automated-testing/` | `TEST_PLAN-*.md` | Merge → `12-doc-consolidation-health/TEST_PLAN.md` |
| `06-automated-testing/` | `REGRESSION.md` | Reference in merge §7 + health (not deleted) |

**12** does **not** read `.docx` (that is **01**). **12** does **not** write `test/` (that is **06**).

## What agents 01 / 06 must not do vs 12

| Rule | Owner |
|------|--------|
| Create `PRD-<basename>.md` | **01** only |
| Create `TEST_PLAN-<basename>.md`, `REGRESSION.md`, `test/` | **06** only |
| Create merged `PRD.md`, `TEST_PLAN.md`, health report | **12** only |
| Update **ACTIVE.md** | **01** only (user may list merged `12…/PRD.md` optionally) |
| Delete `PRD-*.md` or `TEST_PLAN-*.md` | **None** |

## Typical sequence

```
run 01 brief.docx     → PRD-brief.md
run 06 (or 06 brief)  → TEST_PLAN-brief.md, tests
… more requirements …
run 12                → merged PRD + TEST_PLAN + APPLICATION_HEALTH_REPORT
```

**12** is **not** required after each **`run 01`**. Missing `TEST_PLAN-<basename>.md` → **MERGE_REPORT** + health report flag “plan missing for PRD-X”.

## ACTIVE vs 12 scope

| | **ACTIVE** | **12** |
|--|------------|--------|
| Purpose | Current implementation focus (**02–06**) | **All** `PRD-*.md` / `TEST_PLAN-*.md` on disk |
| Maintained by | **01** | Not touched by **12** |

A PRD can exist without being in ACTIVE; **12** still includes it in portfolio health.
