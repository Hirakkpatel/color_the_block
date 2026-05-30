# [Product Name] — Test Plan — [basename]

> File: **`Document/06-automated-testing/TEST_PLAN-<basename>.md`** — paired with **`PRD-<basename>.md`**. Keep when adding new requirements; do not delete other `TEST_PLAN-*.md` files.

| Field | Value |
|-------|-------|
| Version | 1.0 |
| Status | Draft / Active |
| Last updated | [YYYY-MM-DD] |
| Source PRD | Document/01-requirements-to-prd/PRD-<basename>.md v[X.X] |
| Source architecture | Document/02-prd-to-architecture/ARCHITECTURE.md v[X.X] |
| Execution plan | Document/03-task-breakdown/EXECUTION_PLAN.md v[X.X] |
| App regression | Document/06-automated-testing/REGRESSION.md |

---

## 1. Summary

| Test layer | Files | Tests | Passing | Failing |
|------------|-------|-------|---------|---------|
| Unit | 0 | 0 | 0 | 0 |
| Widget | 0 | 0 | 0 | 0 |
| Integration | 0 | 0 | 0 | 0 |
| Regression | 0 | 0 | 0 | 0 |

**Last run:** [command + timestamp + result]

## 2. Test strategy

Flutter test pyramid at repo root: `flutter test` for unit/widget; `integration_test/` on device when present.

## 3. PRD coverage matrix

| PRD ID | Test type | Test file | Test name(s) | Status |
|--------|-----------|-----------|--------------|--------|
| FR-* | Unit | `*_test.dart` | | Planned / Implemented / Pass |

## 4. Unit tests

| File | Covers | PRD / module |
|------|--------|--------------|
| | | |

### 4.1 Inventory

`test/`

## 5. Widget tests

| File | Screen / flow | PRD |
|------|---------------|-----|
| | | |

## 6. Integration tests

| File | Journey | PRD |
|------|---------|-----|
| | | |

### 6.1 Inventory

`integration_test/` (when present)

## 7. Regression (this PRD)

| Reg ID | Description | In REGRESSION.md? | Test file |
|--------|-------------|-------------------|-----------|
| REG-01 | [flow for this PRD] | Yes / link | |

> App-wide REG-* table lives in **`REGRESSION.md`** — update there for release gates.

## 8. Product rules test coverage

| Rule | Test(s) | Status |
|------|---------|--------|
| R-* | | |

## 9. Gaps & planned tests

| Gap | Priority | Target epic |
|-----|----------|-------------|
| | P0 | |

## 10. CI recommendations

| Stage | Command |
|-------|---------|
| PR / local | `flutter analyze` + `flutter test` |
| Pre-release | full suite + agent 09b behavioral flow testing |
