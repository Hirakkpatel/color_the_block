# Repository check-in standards (agent 11)

## Independence

Agent **11** is **not** part of the daily **01 → 06** pipeline. Run only when the user explicitly asks (**`run 11`**, commit and push). Not required after **04** or before/after **07**.

## Document paths

| Artifact | Path | Owner |
|----------|------|-------|
| Check-in report | `Document/11-repository-check-in/REPOSITORY_CHECKIN_REPORT.md` | **11** |
| Execution plan | `Document/03-task-breakdown/EXECUTION_PLAN.md` | **03** / **04** |
| Workspace sync | `Document/10-workspace-sync/WORKSPACE_SYNC_REPORT.md` | **10** |
| Validation | `Document/05-validation/VALIDATION_REPORT.md` | **05** |
| Regression | `Document/06-automated-testing/REGRESSION.md` | **06** |

Do **not** read PRD/plan from repo root — use **`Document/`** paths.

## Purpose

Safely stage, commit, and push **intentional** completed work when the user invokes check-in.

## Scope

### In scope

| Area | Operations |
|------|------------|
| Inspection | `git status`, `git diff` |
| Staging | User-approved `git add` |
| Commit / push | Structured message + traceability |
| Report | `REPOSITORY_CHECKIN_REPORT.md` |

### Out of scope

| Area | Owner |
|------|-------|
| `git fetch` / `git pull` | **10** |
| Implementation | **04** |
| Validation / tests | **05** / **06** (recommend only) |
| Behavioral flow testing | **09B** |
| Deploy | **07** |
| Force push, hard reset | **Forbidden** unless user explicitly requests |

## Pre-check-in gates (recommend, do not auto-run)

| Gate | Recommendation |
|------|----------------|
| `Document/10-workspace-sync/WORKSPACE_SYNC_REPORT.md` | Optional session context |
| `Document/05-validation/VALIDATION_REPORT.md` | Pass or user accepts warnings |
| `flutter test` | Green or user accepts risk |
| No `<<<<<<<` in diff | **Block** commit if present |

## Never stage (denylist)

| Pattern | Reason |
|---------|--------|
| `**/build/` | Build artifacts |
| `**/.dart_tool/` | Flutter tooling |
| `local.properties` | Local SDK/signing paths |
| `*.jks`, `*.keystore` | Secrets |
| `.env`, `*.pem`, `credentials*` | Secrets |
| `**/app-debug.apk`, `**/app-release.apk` | Binaries |
| `*.log` | Noise |

Respect `.gitignore`. Warn if denylisted paths are already tracked.

## Branch policy

| Condition | Action |
|-----------|--------|
| On `main` / `master` | **Warn** — confirm before push |
| Detached HEAD | **Block** |
| No upstream | `git push -u origin <branch>` after confirm |
| Behind remote | **Warn** — user may **`run 10`** pull first |
| Merge in progress | **Block** |

## Commit message format

```
<type>(<scope>): <short summary>

<body — what changed and why>

Task: T-xxx / Epic E-xx (from EXECUTION_PLAN when applicable)
Agent: 11-repository-check-in
```

**Types:** `feat`, `fix`, `docs`, `test`, `refactor`, `chore`

## Push policy

- Never `git push --force` to `main`/`master`.
- Never `--no-verify` unless user requests.
- Never update `git config`.

## Verdicts

| Verdict | Meaning |
|---------|---------|
| **Persisted** | Commit + push OK |
| **Committed locally** | Commit OK; push failed |
| **Nothing to commit** | Clean or declined |
| **Blocked** | Policy or user abort |

## User consent

Show staged summary and commit message before `git commit`, unless the user clearly said “commit and push” with a given message and scope.
