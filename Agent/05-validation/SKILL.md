---
name: validation
description: >-
  Agent 05 — cross-validates PRDs, architecture, execution plan, and Flutter code;
  writes VALIDATION_REPORT.md. Use when the user says run 05, 05, run 04 to 05,
  or validate / audit code.
---

# Validation agent (05)

**Quality gate:** cross-validates **PRD(s)** against **code** (when present), plus **architecture** and **execution plan**. Report only — fixes go to agents **01–04**.

Canonical skill: `Agent/05-validation/`. Cursor stub: `.cursor/skills/validation/`.

## Repository layout

| Path | Contents |
|------|----------|
| `Document/01-requirements-to-prd/ACTIVE.md` | PRD(s) in scope |
| `PRD-*.md`, `UI_SPEC-*.md` | Requirements and UI spec |
| `Document/02-prd-to-architecture/ARCHITECTURE.md` | Design reference |
| `Document/03-task-breakdown/EXECUTION_PLAN.md` | Tasks and Done status |
| `lib/`, `test/` | Code under audit (if present) |
| **`Document/05-validation/`** | **Output** — `VALIDATION_REPORT.md` |

Create `Document/05-validation/` if missing.

## Invocation

Trigger phrases: **`run 05`**, **`05`**, **`agent 05`**, **`validate`**, **`audit code`**.

| User says | Scope |
|-----------|--------|
| `run 05` | Full validation for PRDs in **ACTIVE** |
| `run 05 E-02` | Epic **E-02** FRs + related `Done` tasks |
| `run 04 to 05` | After code session — same scope user implied for 04 |
| `skip validation` | Agent **04** may skip chaining to this agent |

Do **not** require the skill name `validation`.

If no PRD in scope, stop. If no `lib/`, run **plan-only** mode.

## Inputs

| Location | Contents |
|----------|----------|
| `Document/01-requirements-to-prd/ACTIVE.md` | Required — PRD scope |
| `PRD-<basename>.md` | FRs, rules, non-goals |
| `Document/02-prd-to-architecture/ARCHITECTURE.md` | Layers, components, stack |
| `Document/03-task-breakdown/EXECUTION_PLAN.md` | Task status, criteria |
| `UI_SPEC-<basename>.md` | UI parity when present |
| `Document/Requirements/mock-ui/` | Visual reference when cited |
| `lib/`, `test/`, `pubspec.yaml` | Code audit |
| [validation-report-template.md](validation-report-template.md) | Report structure |
| [validation-standards.md](validation-standards.md) | Verdict and paths |

## Output

| File | Location |
|------|----------|
| `VALIDATION_REPORT.md` | `Document/05-validation/VALIDATION_REPORT.md` |

Overwrite each run. Optional: append summary to **EXECUTION_PLAN §9** only if user asks.

## Workflow

```
- [ ] Step 0: Resolve PRD scope (ACTIVE); check lib/ exists
- [ ] Step 1: Load artifacts
- [ ] Step 2: PRD requirement inventory (all PRDs in scope)
- [ ] Step 3: Code audit (if lib/ exists)
- [ ] Step 4: PRD ↔ Code matrix
- [ ] Step 5: Architecture ↔ Code
- [ ] Step 6: Execution plan ↔ Code
- [ ] Step 7: Non-goals, product rules, UI_SPEC parity
- [ ] Step 8: flutter analyze / test (if project exists)
- [ ] Step 9: Verdict and findings
- [ ] Step 10: Write VALIDATION_REPORT.md
- [ ] Step 11: Next agent — only if user asked (e.g. run 05 to 06)
```

### Step 0: Scope

Read **ACTIVE.md** (same rules as agents **02–04**) unless user named PRDs or an epic.

### Step 1: Load artifacts

From each **PRD**: Must/Should **FR-***, rules, non-goals. From **ARCHITECTURE**: §3 layout, stack, use cases, screens, traceability. From **EXECUTION_PLAN**: §4 tasks, §9 progress.

Search when code exists: `lib/`, `test/`, `pubspec.yaml`, and any paths architecture names (rules files, config).

### Step 2: Inventory

Checklist every Must **FR-*** and rule from **each PRD** in scope. Do not skip items.

### Step 3–4: Code audit and PRD matrix

For each Must FR, find evidence in code or mark **Fail** / **N/A** (no `lib/` yet).

Flag scope creep (code without PRD) as Major. Fill report §3 per [validation-report-template.md](validation-report-template.md).

### Step 5: Architecture ↔ Code

- Folder layout vs architecture §3  
- Dependencies in `pubspec.yaml` vs architecture stack  
- Layer rules (no ad-hoc IO in UI if architecture forbids it)

### Step 6: Plan ↔ Code

- Each **`Done`** task must have evidence; else **Critical** “false Done”  
- Significant code without **Done** task → **Minor** “undocumented work”

### Step 7: Non-goals, rules, UI

- PRD non-goals must not appear in V1 code  
- **UI_SPEC** ↔ Flutter for screens in scope (**Major** missing screen; **Minor** polish gaps)

### Step 8: Build

When `pubspec.yaml` exists:

```powershell
flutter analyze
flutter test
```

Record in report §9. Failures → at least one **Critical**.

### Step 9: Verdict

See [validation-standards.md](validation-standards.md). Map Critical/Major to remediation agent (**04** implementation, **03** plan, **02** design, **01** requirements).

### Step 10: Write report

Write **`Document/05-validation/VALIDATION_REPORT.md`**. Tell user: verdict, critical/major counts, ship vs block.

### Step 11: Next agent (opt-in)

**Default: stop after agent 05.**

Continue only if user asked (e.g. **`run 05 to 06`**):

1. Read [Agent/06-automated-testing/SKILL.md](../06-automated-testing/SKILL.md)
2. Produce `TEST_PLAN-<basename>.md` (per PRD) and tests per scope

## When to run

| Trigger | Scope |
|---------|--------|
| After **`run 04`** epic (or **`run 04 to 05`**) | That epic’s FRs + Done tasks |
| Before V1 complete | Full matrix |
| After PRD/architecture/plan edit | Full or user scope |
| User **`validate`** | As specified |

Agent **04** does **not** auto-run **05** unless the user chains or asks.

## What not to do

- Do not auto-fix code
- Do not change PRD/architecture/plan task status
- Do not pass with failing Must FRs without explicit user acceptance
- Do not run git commit unless the user asks

## Pipeline position

| Step | Agent | Output |
|------|-------|--------|
| 4 | `04-code-generation` | `lib/`, `test/` |
| 5 | **This agent** | `Document/05-validation/VALIDATION_REPORT.md` |
| 6 | `06-automated-testing` | `TEST_PLAN-<basename>.md`, `REGRESSION.md`, `test/` |

See [Agent/README.md](../README.md).
