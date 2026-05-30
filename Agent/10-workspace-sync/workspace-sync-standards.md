# Workspace sync standards (agent 10)

## Independence

Agent **10** is **not** part of the daily **01 → 06** pipeline. Run only when the user asks (**`run 10`**). Not required before **04**, **07**, or any other agent.

## Document paths

| Artifact | Path | Owner |
|----------|------|-------|
| Sync report | `Document/10-workspace-sync/WORKSPACE_SYNC_REPORT.md` | **10** only |
| Execution plan | `Document/03-task-breakdown/EXECUTION_PLAN.md` | **03** / **04** |
| Validation | `Document/05-validation/VALIDATION_REPORT.md` | **05** |
| Tests | `Document/06-automated-testing/` | **06** |
| Deploy | `Document/07-deployment/DEPLOYMENT.md` | **07** |
| Feedback | `Document/08-feedback-iteration/` | **08** |
| Journey model | `Document/09a-behavioral-flow-modeling/` | **09A** |
| Behavioral flow test | `Document/09b-behavioral-flow-testing/BEHAVIORAL_FLOW_TEST_REPORT.md` | **09B** |
| Portfolio | `Document/12-doc-consolidation-health/` | **12** |

Do **not** read PRD/architecture from repo root — use **`Document/`** paths only.

## Purpose

**Development-session startup**: synchronize git (when appropriate) and restore **execution continuity** from pipeline docs so humans and agents know what to run next.

## Scope

### In scope

| Area | Operations |
|------|------------|
| Git | `git fetch`, optional `git pull --ff-only` |
| Status | Branch, ahead/behind, dirty tree |
| Context | Summarize key `Document/` artifacts |
| Routing | Recommend next agent (**01–12**, **09A**, **09B**) |

### Out of scope

| Area | Owner |
|------|-------|
| Implementation | **04** |
| Commit / push | **11** (or user) |
| Deploy | **07** |
| Validation / tests / device QA | **05**, **06**, **09B** |
| PRD / architecture authoring | **01–03** |

## Pull policy

| Condition | Action |
|-----------|--------|
| Clean tree, FF possible | `git pull --ff-only` if user asked or start-of-day policy |
| Local unpushed commits | **Warn** — no pull without consent |
| Non-FF merge needed | **Stop** — user resolves |
| Conflicts | **Blocked** |
| Not a git repo | Context-only; **Ready with warnings** |

## Verdicts

| Verdict | Meaning |
|---------|---------|
| **Ready** | Safe to proceed with implementation |
| **Ready with warnings** | Stale docs, dirty tree, or behind remote — proceed with care |
| **Blocked** | Conflicts or failed pull — fix before **04** |

## Continuity sources (read when present)

1. `Document/10-workspace-sync/WORKSPACE_SYNC_REPORT.md` — prior session
2. `Document/03-task-breakdown/EXECUTION_PLAN.md`
3. `Document/01-requirements-to-prd/ACTIVE.md` + active `PRD-*.md`
4. `Document/05-validation/VALIDATION_REPORT.md`
5. `Document/06-automated-testing/REGRESSION.md` + `TEST_PLAN-*.md`
6. `Document/09a-behavioral-flow-modeling/RUNTIME_STEPS.md`, `RUNTIME_JOURNEYS.md`
7. `Document/09b-behavioral-flow-testing/BEHAVIORAL_FLOW_TEST_REPORT.md`
8. `Document/07-deployment/DEPLOYMENT.md` §9
9. `Document/08-feedback-iteration/ITERATION_BACKLOG.md`, latest `FEEDBACK_REPORT-*.md`
10. `Document/12-doc-consolidation-health/APPLICATION_HEALTH_REPORT.md`
11. `git log -5 --oneline`, `git diff --stat` if dirty

## Routing

| Situation | Suggest |
|-----------|---------|
| New `.docx` in `Document/Requirements/` | **01** → **02** → **03** → **04** |
| Plan ready, code behind | **04** |
| Code changed, validation stale | **05** |
| Validation OK, tests not run | **06** |
| Weekly journey hygiene | **`run 09a`** / **`run 09b`** (independent) |
| Release | **07** after **05** + **06** |
| Production feedback | **08** |
| Portfolio review | **12** |
| End session | **11** |

## Safety

- No `git push --force`, `reset --hard`, or `clean -fd` unless user explicitly requests.
- No committing secrets (`local.properties`, keystores, `.env`).
- No auto-stash without telling the user.
