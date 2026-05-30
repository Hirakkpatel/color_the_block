# Code generation standards (Agent 04)

## Scope

- **Writes application code** in `lib/`, `test/`, `integration_test/` at repo root.
- **Updates** task status in **`Document/03-task-breakdown/EXECUTION_PLAN.md`** only (do not rewrite the whole plan).
- Optional notes in **`Document/04-code-generation/`** only if the user asks for a session log.

## Required inputs

| Input | Path |
|-------|------|
| Execution plan | `Document/03-task-breakdown/EXECUTION_PLAN.md` |
| Architecture | `Document/02-prd-to-architecture/ARCHITECTURE.md` |
| **ACTIVE** | `Document/01-requirements-to-prd/ACTIVE.md` — lists PRD(s) in scope |
| PRD(s) | `Document/01-requirements-to-prd/PRD-<basename>.md` per **ACTIVE** (or user-named in invocation) |
| UI spec | `UI_SPEC-<basename>.md` for UI tasks when file exists |
| Mock UI | `Document/Requirements/mock-ui/` when architecture or UI spec references it |

If the plan is missing, stop — user must **`run 03`** first.

## Source of truth (priority)

1. **ARCHITECTURE.md**
2. **EXECUTION_PLAN.md** (current task + criteria)
3. **PRD(s)** and **UI_SPEC** for behavior and copy
4. Existing **`lib/`** patterns when the repo is not empty

Stack (Firebase, state management, etc.) comes from **architecture / PRD / `pubspec.yaml`** — do not assume a fixed backend or product id.

## Session scope

| User says | Scope |
|-----------|--------|
| `run 04` | First eligible `Todo` through **one epic** (default), then stop and report |
| `run 04 E-02` / `implement E-02` | All tasks in that epic |
| `run 04 T-012` | Single task |
| `continue` / `continue 04` | Resume from first `Todo` |

Do not implement post-V1 items in **EXECUTION_PLAN §7**.

## Quality gate

- `flutter analyze` — zero errors before marking tasks **Done** (when project exists).
- `flutter test` for areas with tests or when the task requires them.
- Do not mark **Done** if build or task acceptance criteria fail.

## UI changes → agent 09a (optional)

After agent **04** completes a large UI epic, user may run **`run 09a delta`** ad hoc. Weekly **`run 09a`** + **`run 09b`** (independent, like **`run 12`**) is the default cadence for journey stability.

## Firestore rules → agent 07

When agent **04** creates or edits **`firestore.rules`** or **`firebase.json`**, it must signal agent **07**:

```powershell
powershell -ExecutionPolicy Bypass -File "Agent/07-deployment/scripts/mark-firestore-rules-pending.ps1" -TaskId T-0NN
```

(`T-0NN` = task id when known.)

This sets **`Document/07-deployment/firestore-rules-state.json`** with **`pendingDeploy": true`**. Agent **07** deploys rules only when **pending**, **hash changed**, **never deployed**, or **`-ForceFirestoreRulesDeploy`**.

Manual edits to `firestore.rules` without the script still deploy on **07** when the file hash differs from **`lastDeployedHash`**.

## Chaining

- **Default:** stop after code session; do **not** auto-run agent **05** or **06**.
- **`run 04 to 05`** or explicit “validate” → agent **05** (when aligned).

## What not to do

- Do not regenerate PRD, architecture, or full execution plan
- Do not skip dependency order
- Do not refactor unrelated code in the same task
