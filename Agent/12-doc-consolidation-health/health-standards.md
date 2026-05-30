# Health report standards (Agent 12)

## Purpose

After merge, audit **whole-application** alignment using:

- **`Document/12-doc-consolidation-health/PRD.md`** (checklist for requirements)
- **`Document/12-doc-consolidation-health/TEST_PLAN.md`** (checklist for tests)

## Read-only on code

| Allowed | Forbidden |
|---------|-----------|
| Read/search `lib/`, `test/`, `pubspec.yaml` | Edit any application source or test file |
| Run `flutter analyze` / `flutter test` and record results | Fix failures in this agent |

Remediation → agents **04**, **06**, **05**, **01** — listed in health report §10.

## Status values

| Status | Meaning |
|--------|---------|
| **In line** | Evidence in arch + plan + code (or tests) as applicable |
| **Partial** | Some layers present, gaps remain |
| **Not in line** | Missing or wrong vs merged doc |
| **N/A** | No code yet, or not applicable |

## Requirement row checks (per Must FR-*)

| Layer | Source |
|-------|--------|
| Architecture | §11 traceability or component list |
| Execution plan | Task refs + **Done** / **Todo** |
| Code | `lib/` path or symbol |
| Test plan | Row in merged **TEST_PLAN.md** |
| Test code | `test/` file exists |

## Test row checks

| Layer | Source |
|-------|--------|
| Merged test plan | **TEST_PLAN.md** §3–§5 |
| Test file | `test/` or `integration_test/` |
| Last run | §9 of health report if `flutter test` ran |
| REGRESSION | **REGRESSION.md** vs REG-* |

## Overall posture

| Verdict | When |
|---------|------|
| **Healthy** | No **Not in line** on Must FR; regression tests green or N/A |
| **At risk** | Partials or open merge conflicts |
| **Unhealthy** | Must FR or REG **Not in line** without accepted waiver |

## When to re-run

- Weekly portfolio review
- After several **`run 01`** / **`run 06`** cycles
- Before release (with **05** / **07** as separate gates)
