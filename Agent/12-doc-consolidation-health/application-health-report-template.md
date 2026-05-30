# [Product Name] — Application health report

| Field | Value |
|-------|-------|
| Report ID | HEALTH-[YYYYMMDD]-[nn] |
| Date | [YYYY-MM-DD HH:mm] |
| Agent | 12-doc-consolidation-health |
| Merged PRD | Document/12-doc-consolidation-health/PRD.md v[X.X] |
| Merged test plan | Document/12-doc-consolidation-health/TEST_PLAN.md v[X.X] |
| Code revision | [git SHA or unversioned] |

---

## 1. Executive summary

**Overall posture:** Healthy / At risk / Unhealthy

| Area | In line | Partial | Not in line |
|------|---------|---------|-------------|
| Requirements (Must FR) | | | |
| Tests (merged plan) | | | |
| Regression (REG-*) | | | |

**Top issues:**

1. [Issue]
2. [Issue]

## 2. Scope

| Artifact | Used |
|----------|------|
| Merged PRD | Yes |
| Merged TEST_PLAN | Yes |
| ARCHITECTURE.md | Yes / No |
| EXECUTION_PLAN.md | Yes / No |
| lib/ | Yes / No (N/A if absent) |
| test/ | Yes / No |
| REGRESSION.md | Yes / No |

## 3. Requirements ↔ product (from merged PRD)

| PRD ID | Priority | Arch | Plan | Code | Test plan | Test code | Overall |
|--------|----------|------|------|------|-----------|-----------|---------|
| FR-001 | Must | | | | | | In line / Partial / Not in line / N/A |

## 4. Product rules (R-*)

| Rule ID | Enforced in code | Tested | Status |
|---------|------------------|--------|--------|
| R-001 | | | |

## 5. Tests ↔ merged TEST_PLAN

| Test ref | In test/ | Passing (last run) | PRD ref | Status |
|----------|----------|-------------------|---------|--------|
| | | | | |

## 6. Regression (REG-*)

| Reg ID | In REGRESSION.md | In test/ | Last run | Status |
|--------|------------------|----------|------------|--------|
| REG-01 | | | | |

## 7. Cross-document issues

| ID | Type | Description | Ref |
|----|------|-------------|-----|
| H-001 | Merge conflict | | MERGE_REPORT |

## 8. Merge conflicts still open

[From MERGE_REPORT.md — product decisions needed]

## 9. Build & test (read-only run)

```
flutter analyze: [PASS / FAIL / SKIPPED]
flutter test:    [PASS / FAIL / SKIPPED]
```

## 10. Recommended actions

| Priority | Action | Agent |
|----------|--------|-------|
| P0 | | 04 / 06 / 05 / 01 |

## 11. Re-run

Re-run **`run 12`** after significant **01**, **04**, or **06** changes or weekly for portfolio health.
