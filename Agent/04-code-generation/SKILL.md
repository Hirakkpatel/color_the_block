---
name: code-generation
description: >-
  Agent 04 — implements EXECUTION_PLAN tasks in lib/ and test/. Use when the user
  says run 04, 04, agent 04, run 03 to 04, implement E-01, or run 04 to 05.
  Reads plan and architecture from Document/.
---

# Code generation agent (04)

**Writes real Flutter code** by executing tasks from **`Document/03-task-breakdown/EXECUTION_PLAN.md`**, guided by **`Document/02-prd-to-architecture/ARCHITECTURE.md`** and PRD(s) in scope.

Canonical skill: `Agent/04-code-generation/`. Cursor stub: `.cursor/skills/code-generation/`.

## Repository layout

| Path | Contents |
|------|----------|
| `Document/03-task-breakdown/EXECUTION_PLAN.md` | **Required** — task order, criteria, status |
| `Document/02-prd-to-architecture/ARCHITECTURE.md` | **Required** — structure, stack, components |
| `Document/01-requirements-to-prd/ACTIVE.md` | PRD(s) in scope |
| `PRD-*.md`, `UI_SPEC-*.md` | Behavior and UI acceptance |
| **`lib/`**, **`test/`** | **This agent’s output** (repo root) |
| `Document/04-code-generation/` | Optional session notes only |

## Invocation

Trigger phrases: **`run 04`**, **`04`**, **`agent 04`**, **`continue 04`**.

| User says | Scope |
|-----------|--------|
| `run 04` | Default: first `Todo` through **one epic**, then stop |
| `run 04 E-02` | Epic **E-02** only |
| `run 04 T-012` | Task **T-012** only |
| `run 03 to 04` | Continue from agent 03 in same session |
| `continue 04` | Resume from first `Todo` whose deps are `Done` |

Do **not** require the skill name `code-generation`.

If **`EXECUTION_PLAN.md`** is missing, stop — tell user to **`run 03`** first.

## Inputs

| Location | Contents |
|----------|----------|
| `Document/03-task-breakdown/EXECUTION_PLAN.md` | Required |
| `Document/02-prd-to-architecture/ARCHITECTURE.md` | Required |
| `Document/01-requirements-to-prd/ACTIVE.md` | Required — which `PRD-*.md` files are in scope (unless user names PRDs in the command) |
| `PRD-<basename>.md` | Required — one or more per **ACTIVE** (or user-named) |
| `UI_SPEC-<basename>.md` | Required for UI tasks when file exists |
| `Document/Requirements/mock-ui/` | Visual reference when cited |
| [coding-standards.md](coding-standards.md) | Dart / Flutter conventions |
| [code-generation-standards.md](code-generation-standards.md) | Paths, scope, quality bar |

## Output

| Output | Location |
|--------|----------|
| Flutter source | `lib/` |
| Tests | `test/`, `integration_test/` (per task) |
| Project config | `pubspec.yaml`, `android/`, `ios/` as tasks require |
| Firestore rules signal | `Document/07-deployment/firestore-rules-state.json` — **`pendingDeploy`** via `mark-firestore-rules-pending.ps1` when rules change |
| Updated plan | `Document/03-task-breakdown/EXECUTION_PLAN.md` — task **Status** → `Done` |

## Workflow

```
- [ ] Step 0: Confirm EXECUTION_PLAN exists; resolve PRD scope (ACTIVE)
- [ ] Step 1: Read plan, architecture, PRD(s), coding standards
- [ ] Step 2: Determine scope (epic / task / continue)
- [ ] Step 3: Dependency gate for next task(s)
- [ ] Step 4: Implement code
- [ ] Step 5: Build and fix errors
- [ ] Step 6: Verify acceptance criteria
- [ ] Step 7: Mark tasks Done in EXECUTION_PLAN.md
- [ ] Step 8: Next agents — only if user asked (e.g. run 04 to 05)
- [ ] Step 9: Report progress
```

### Step 0: Resolve scope

Read **`Document/03-task-breakdown/EXECUTION_PLAN.md`** and **`Document/02-prd-to-architecture/ARCHITECTURE.md`**. Load PRDs from **ACTIVE.md** (same rules as agents **02** / **03**) unless the user named basenames or an epic/task id.

### Step 1: Read sources

- Find first **`Todo`** task whose dependencies are **`Done`** (or none).
- Re-read architecture sections referenced by that epic (structure, data, domain, screens).
- For UI tasks: read matching **UI_SPEC-<basename>.md** — Flutter Material 3, not a web stack port.

See [code-generation-standards.md](code-generation-standards.md).

### Step 2: Determine scope

| User intent | Scope |
|-------------|--------|
| `run 04` (no qualifier) | **One epic** (first with `Todo` work), then stop and ask to continue |
| `implement E-0N` / `run 04 E-0N` | All tasks in that epic |
| `implement T-0NN` / `run 04 T-0NN` | Single task |
| `continue 04` | From first eligible `Todo` |

### Step 3: Dependency gate

Before **T-00N**: every task in **Depends on** must be **`Done`** in the plan. If blocked, implement the blocker first or tell the user.

### Step 4: Implement

For each task in scope:

1. Use the task’s components, description, and acceptance criteria.
2. Create or edit only files required by that task.
3. Follow [coding-standards.md](coding-standards.md) and architecture **`lib/`** layout.
4. Prefer one clean vertical slice over scattered stubs.

**Bootstrap epics** (when plan says so): `pubspec.yaml`, `lib/main.dart`, theme, navigation shell, folders per architecture §3.

**Firestore rules:** If you create or edit **`firestore.rules`** or **`firebase.json`**, run (or equivalent state update):

```powershell
powershell -ExecutionPolicy Bypass -File "Agent/07-deployment/scripts/mark-firestore-rules-pending.ps1" -TaskId T-0NN
```

Agent **07** will deploy rules on the next **`run 07`** only when **pending**, **changed**, or **first deploy**. See [code-generation-standards.md](code-generation-standards.md).

### Step 5: Build

After each epic or before ending the session (when `pubspec.yaml` exists):

```powershell
flutter analyze
flutter test
```

Run `flutter build apk --debug` when the epic or user requires a full app build. Fix analyzer and test failures before marking **Done**.

### Step 6: Verify acceptance criteria

- Satisfy every checkbox in the task block.
- Add minimal tests when the task or plan §6 requires them.

### Step 7: Update execution plan

In **`Document/03-task-breakdown/EXECUTION_PLAN.md`**:

- Set completed tasks to **`Done`** in epic tables.
- Update §9 progress summary.

### Step 8: Next agents (opt-in only)

**Default: stop after agent 04** (report only).

Continue only if the user asked (e.g. **`run 04 to 05`**, “validate this epic”):

1. Read [Agent/05-validation/SKILL.md](../05-validation/SKILL.md)
2. Produce `Document/05-validation/VALIDATION_REPORT.md` for the implemented scope

Do **not** auto-run **05** or **06** unless requested. If the user said “skip validation”, skip this step.

### Step 9: Report

Tell the user:

- Tasks completed (IDs + titles)
- Files created/modified (summary)
- Build / analyze / test result
- Next recommended task ID
- Whether validation or tests were run (if chained)

## What not to do

- Do not skip tasks out of dependency order
- Do not mark **Done** without meeting criteria and a clean analyze (when project exists)
- Do not contradict Must requirements in PRD(s)
- Do not regenerate PRD, architecture, or full execution plan
- Do not run git commit unless the user asks

## Pipeline position

| Step | Agent | Output |
|------|-------|--------|
| 3 | `03-task-breakdown` | `Document/03-task-breakdown/EXECUTION_PLAN.md` |
| 4 | **This agent** | `lib/`, `test/` |
| 5 | `05-validation` | `Document/05-validation/VALIDATION_REPORT.md` |

See [Agent/README.md](../README.md).
