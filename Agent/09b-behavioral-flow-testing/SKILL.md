---
name: behavioral-flow-testing
description: >-
  Agent 09B — weekly user-journey stability on device/emulator using
  Document/09a-behavioral-flow-modeling/ journeys. Independent of daily 01-06 and
  of agent 09A schedule. Use run 09b, 09b weekly. Writes
  BEHAVIORAL_FLOW_TEST_REPORT.md.
---

# Behavioral flow testing agent (09B)

**Device/emulator behavioral flow testing** for critical user journeys: crashes, red screens, keyboard/dialog issues, navigation failures. Complements **06** (`flutter test`) — does not replace it.

**Independent like agent 12** — typical cadence: **weekly** journey stability check. **Not** in the daily **01 → 06** path and **not** required before **07** deploy (unless you explicitly gate release on behavioral flow testing).

Canonical skill: `Agent/09b-behavioral-flow-testing/`. Cursor stub: `.cursor/skills/behavioral-flow-testing/` (add when present).

## Independence (vs 09A and vs daily flow)

| | **09B** | **09A** | Daily **01–06** |
|---|--------|---------|------------------|
| Role | Run journeys on device | Maintain step/journey model | Build + test in CI |
| Schedule | **Weekly** (recommended) | **Weekly** (recommended) | Per epic |
| Runs same day as **09A**? | Optional | Optional | — |
| Blocks **07** by default? | **No** | **No** | — |

**09B** reads the model files **09A** maintains. If the model is missing, **stop** and bootstrap once with **`run 09a`**. If the model is **stale**, **warn** in the report and recommend **`run 09a`** — do **not** hard-require **09A** the same session unless user asks.

## Repository layout

| Path | Contents |
|------|----------|
| `Document/09a-behavioral-flow-modeling/RUNTIME_STEPS.md` | Step catalog — **read only** (owned by **09A**) |
| `Document/09a-behavioral-flow-modeling/RUNTIME_JOURNEYS.md` | Journeys — **09B** updates **Last result** only |
| `Document/05-validation/VALIDATION_REPORT.md` | Optional — prioritize P0 areas |
| `Document/06-automated-testing/REGRESSION.md`, `TEST_PLAN-*.md` | Regression context |
| `Document/01-requirements-to-prd/PRD-*.md` | Release-critical FRs |
| `Document/08-feedback-iteration/` | Optional crash notes |
| `lib/`, `pubspec.yaml` | App under test |
| **`Document/09b-behavioral-flow-testing/BEHAVIORAL_FLOW_TEST_REPORT.md`** | **Output** — verdict + findings |
| [behavioral-flow-testing-standards.md](behavioral-flow-testing-standards.md) | Tiers, finding classes |
| [behavioral-flow-test-report-template.md](behavioral-flow-test-report-template.md) | Report structure |
| [scripts/run-behavioral-flow-preflight.ps1](scripts/run-behavioral-flow-preflight.ps1) | Optional preflight |

Create `Document/09b-behavioral-flow-testing/` if missing.

## Invocation

Trigger phrases: **`run 09b`**, **`09b`**, **`agent 09b`**, **`run 09b weekly`**, **`behavioral flow testing`**.

| User says | Scope |
|-----------|--------|
| `run 09b` / `run 09b weekly` | Default: P0 / `release_blocker` journeys |
| `run 09b full` | All journeys in model |
| `run 09b P0` | Release-blocker set only |
| `run 09a to 09b` | User explicitly chains model refresh then device QA |

Do **not** auto-run **04**, **06**, or **07** after **09B**.

## Outputs

| Output | Location |
|--------|----------|
| **`BEHAVIORAL_FLOW_TEST_REPORT.md`** | **`Document/09b-behavioral-flow-testing/BEHAVIORAL_FLOW_TEST_REPORT.md`** |
| Journey **Last result** | `Document/09a-behavioral-flow-modeling/RUNTIME_JOURNEYS.md` only |

Do **not** redefine **S-xxx** / **RT-xxx** (**09A**). Do **not** write report at repo root.

## Workflow

```
- [ ] Step 0: Model files exist; resolve step IDs (warn if stale vs 04 Done)
- [ ] Step 1: Select journeys from RUNTIME_JOURNEYS.md (P0 / release_blocker; see behavioral-flow-testing-standards § journey selection)
- [ ] Step 2: Pre-flight — flutter test, device, build
- [ ] Step 3: Execute journeys (Tier A or B)
- [ ] Step 4: Classify findings; route to 04 / 06 / 08 / 09A
- [ ] Step 5: Write BEHAVIORAL_FLOW_TEST_REPORT.md
- [ ] Step 6: Next agents — opt-in only
```

### Step 0: Model (read-only)

| Condition | Action |
|-----------|--------|
| No `RUNTIME_STEPS.md` / `RUNTIME_JOURNEYS.md` | **Stop** — user runs **`run 09a`** once to bootstrap |
| Orphan **S-xxx** in journey | Mark journey **Blocked**; note **09A** gap in report |
| Model older than recent **04** UI in same module | **Warn** — recommend **`run 09a`**; user may still run **09B** |

**Importance / “most used”:** **09B** does not rank journeys itself. It runs **RT-xxx** rows tagged **P0** or **`release_blocker: yes`** (and optional boosts from **05** / **08** / Feedback) per [behavioral-flow-testing-standards.md](behavioral-flow-testing-standards.md). **09A** sets **Priority**, **release_blocker**, and **usage_signal** from PRD **Must** FRs, validation P0, risk patterns, and (when present) **`Document/Feedback/analytics.md`**.

### Step 2: Pre-flight

| Gate | Action if fail |
|------|----------------|
| `flutter test` | **Stop** — **`run 06`** |
| Device / emulator (Tier A) | Tier B manual, or stop if user required device |
| App builds | **`run 04`** |

Optional: [scripts/run-behavioral-flow-preflight.ps1](scripts/run-behavioral-flow-preflight.ps1).

### Step 3: Execute

**Tier A:** `flutter test integration_test -d <device>` when present.

**Tier B:** `flutter run` + follow **RT-xxx** using **S-xxx** from `Document/09a-behavioral-flow-modeling/RUNTIME_STEPS.md`.

### Step 4: Route fixes

| Finding | Route |
|---------|--------|
| App bug | **04** |
| Automatable test | **06** |
| Spec drift | **05** or **01** |
| Missing/wrong step or journey | **09A** (user schedules — not auto) |

### Step 5: Verdict

| Verdict | Meaning |
|---------|---------|
| **Pass** | All scoped release-blocker journeys Pass |
| **Pass with warnings** | Non-blockers documented |
| **Fail** | Any release-blocker Fail |

### Step 6: Next agents (opt-in)

Suggest **04** / **06** / **`run 09a`** if model gap. **Do not** auto-run **07** unless user ties release to this report.

## Weekly cadence (recommended)

| When | Action |
|------|--------|
| **Weekly** | Run P0 journeys — user journey stability |
| Same week as **`run 09a`** | Fine — model refresh then execute, or reverse |
| Before store release (optional) | User may require **Pass** for **07** — not default pipeline |
| After **08** crash | Crash-mapped **RT-*** |
| After large UI change | Optional extra **`run 09b`**; **`run 09a`** optional ad hoc |

**Not** on every commit — **06** covers CI.

## Relationship to agent 09A

| **09A** | **09B** |
|---------|--------|
| Owns definitions | Consumes + executes |
| Weekly model hygiene | Weekly execution proof |
| No device | Device/emulator |

Neither agent blocks the other. Neither is required in **`run 01` … `run 06`**.

## Relationship to agent 12

| Agent | Periodic focus |
|-------|----------------|
| **12** | Doc + code portfolio health |
| **09A** | Journey model currency |
| **09B** | Journey behavior on device |

## What not to do

- Do not replace **06** or skip **`flutter test`**
- Do not edit step/journey definitions (**09A**)
- Do not auto-chain **09A**, **04**, or **07**
- Do not write `BEHAVIORAL_FLOW_TEST_REPORT.md` at repo root

## Pipeline position

| Agent | Role |
|-------|------|
| **01–06** | Daily delivery |
| **09A** | Weekly model (independent) |
| **09B** | Weekly device QA (independent) |
| **07** | Deploy (optional; may read report if user gates on it) |
| **08** | Feedback (may inform **09B** / **09A**) |
| **12** | Weekly doc health (independent) |

## Example invocations

- **`run 09b weekly`**
- **`run 09b P0`**
- **`run 09a to 09b`** (only when user asks)
- `@Agent/09b-behavioral-flow-testing/SKILL.md`
