# Validation standards (Agent 05)

## Scope

- **Report only** — no code, PRD, architecture, or plan edits.
- One file: **`Document/05-validation/VALIDATION_REPORT.md`** per run (overwrite).

## Required inputs

| Input | Path |
|-------|------|
| **ACTIVE** | `Document/01-requirements-to-prd/ACTIVE.md` |
| PRD(s) | `Document/01-requirements-to-prd/PRD-<basename>.md` per ACTIVE |
| Architecture | `Document/02-prd-to-architecture/ARCHITECTURE.md` |
| Execution plan | `Document/03-task-breakdown/EXECUTION_PLAN.md` |
| Code (when present) | `lib/`, `test/`, `pubspec.yaml` |

Optional: `UI_SPEC-<basename>.md`, `Document/Requirements/mock-ui/`.

If no PRD in scope, stop. If no `lib/`, run **plan-only** (PRD ↔ architecture ↔ plan).

## Verdict rules

| Verdict | When |
|---------|------|
| **Fail** | Any **Critical** finding, or Must **FR** marked **Fail** without user acceptance |
| **Pass with warnings** | No Critical; Major/Minor documented |
| **Pass** | No Critical; no Must **Fail** |

| Severity | Examples |
|----------|----------|
| **Critical** | Must FR missing; false **Done** task; `flutter analyze` errors |
| **Major** | Partial Must FR; layer violation; non-goal in V1 code |
| **Minor** | Undocumented work; UI polish gap vs UI_SPEC |
| **Info** | Suggestions, doc drift |

## Remediation routing

| Finding type | Agent |
|--------------|-------|
| Code / implementation | **04** |
| Plan / task criteria | **03** |
| Architecture / design | **02** |
| Requirements / scope | **01** |

## Chaining

- **Default:** stop after report.
- **`run 05 to 06`** — tests agent (when aligned).
- Agent **04** does not auto-run **05** unless user chains or asks.

## What not to do

- Do not mark execution plan tasks **Done** / **Todo**
- Do not pass with open Critical findings unless user explicitly accepts risk
