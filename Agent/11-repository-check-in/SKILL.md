---
name: repository-check-in
description: >-
  Agent 11 — independent repository check-in. Review changes, stage intentional
  files, commit and push when user asks. Writes REPOSITORY_CHECKIN_REPORT under
  Document/11-repository-check-in/. Use run 11, 11, agent 11, commit and push.
  Does not pull (agent 10) or implement code.
---

# Repository check-in agent (11)

**Independent** — persists **completed, intentional** work to git when **you** explicitly ask. **Not** in the daily **00 → 01 → … → 06** pipeline and **not** required after **04** or **07**.

Reviews diffs, enforces denylist, drafts traceable commit messages, commits and pushes (with confirmation). Does **not** pull (**10**), implement (**04**), validate (**05**), test (**06**), or deploy (**07**).

Canonical skill: `Agent/11-repository-check-in/`. Cursor stub: `.cursor/skills/repository-check-in/`.

## Independence (vs daily pipeline)

| | **11** | Daily **00–06** |
|---|--------|------------------|
| Role | Optional git commit/push | Build product |
| Required after **04**? | **No** | — |
| Pairs with **10**? | **No** — both independent; **10** does not commit |

## Repository layout

| Path | Role |
|------|------|
| Git repo | Project root (`pubspec.yaml`) |
| `Document/03-task-breakdown/EXECUTION_PLAN.md` | Task IDs for commit message |
| `Document/10-workspace-sync/WORKSPACE_SYNC_REPORT.md` | Optional session context |
| `Document/05-validation/VALIDATION_REPORT.md` | Optional gate reminder |
| `Document/06-automated-testing/REGRESSION.md` | Optional |
| `.gitignore` | Repo root |
| **`Document/11-repository-check-in/REPOSITORY_CHECKIN_REPORT.md`** | **Output** |
| [check-in-standards.md](check-in-standards.md) | Denylist, messages |
| [check-in-report-template.md](check-in-report-template.md) | Report scaffold |
| [scripts/prepare-check-in.ps1](scripts/prepare-check-in.ps1) | Pre-flight |

Create `Document/11-repository-check-in/` if missing.

## Invocation

Trigger phrases: **`run 11`**, **`11`**, **`agent 11`**, **`commit and push`**, **`check in`**, **`end of day check-in`**.

| User says | Action |
|-----------|--------|
| `run 11` | Full workflow (confirm stage list + message unless user said commit all) |
| Preview only | Steps 1–5; stop before commit |
| `commit and push` with scope | Stage listed paths → commit → push |

**Explicit invocation required** — do not commit because daily pipeline finished.

## Outputs

| Output | Location |
|--------|----------|
| **`REPOSITORY_CHECKIN_REPORT.md`** | **`Document/11-repository-check-in/REPOSITORY_CHECKIN_REPORT.md`** |
| Git commit + push | Remote (when user confirms) |

Do **not** write report at repo root.

## Workflow

```
- [ ] Step 1: Confirm user invoked check-in
- [ ] Step 2: Run prepare-check-in.ps1
- [ ] Step 3: Branch, denylist, conflict markers
- [ ] Step 4: Remind 05/06 gates if stale (do not auto-run)
- [ ] Step 5: Propose files to stage — user confirms
- [ ] Step 6: git add (never blind git add .)
- [ ] Step 7: Draft message — user confirms
- [ ] Step 8: git commit
- [ ] Step 9: git push (-u if needed)
- [ ] Step 10: Verify status
- [ ] Step 11: Write REPOSITORY_CHECKIN_REPORT.md
```

### Step 2: Pre-flight

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File "Agent/11-repository-check-in/scripts/prepare-check-in.ps1"
```

### Step 3: Block vs warn

| **Block** | **Warn** |
|-----------|----------|
| Conflict markers in diff | Behind remote |
| Denylisted secrets staged | On `main` without confirm |
| Detached HEAD | Stale validation / tests not run |

### Step 6–9: Commit and push

Follow [check-in-standards.md](check-in-standards.md). Reference **T-xxx** / **E-xx** from `Document/03-task-breakdown/EXECUTION_PLAN.md`.

**Never** `git push --force` to `main`/`master`. **Never** update `git config`. **Never** `--no-verify` unless user asks.

### Step 11: Report

Report ID: `CI-YYYYMMDD-NN`.

## When to run

| Trigger | Action |
|---------|--------|
| End of session (user asks) | **`run 11`** |
| Feature / epic done | Scoped commit |
| Before PR | Commit + push branch |
| User: commit and push | Full workflow |

Ad hoc — independent, not scheduled like weekly **09A**/**09B**/**12**.

## What not to do

- Do not `git fetch` / `git pull` (**10**)
- Do not edit `lib/` except via user-approved commit contents
- Do not commit without explicit user request
- Do not auto-run after **04**, **06**, or **07**

## Pipeline position

| Agent | In daily **00 → 06**? |
|-------|------------------------|
| **11** | **No** — independent |
| **10** | **No** — independent |
| **00–06** | **Yes** |

## Verdicts

| Verdict | Meaning |
|---------|---------|
| **Persisted** | Committed and pushed |
| **Committed locally** | Commit OK; push failed |
| **Nothing to commit** | Clean or user aborted |
| **Blocked** | Policy violation or abort |

## Example invocations

- **`run 11`**
- “Commit and push — only `lib/` and `Document/`”
- `@Agent/11-repository-check-in/SKILL.md`

## Complements

| Agent | Relationship |
|-------|----------------|
| **10** | Pull/sync; **11** pushes when user asks |
| **04** | Source of `lib/` / `test/` diffs |
| **05–06** | Recommend before large commits |
| **07** | Deploy separate from source check-in |
