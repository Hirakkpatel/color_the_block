# Behavioral flow testing standards (agent 09B)

## Independence

Agent **09B** is **not** part of the daily **01 → 06** pipeline and is **not** required before **07** unless the user explicitly gates release on behavioral flow testing.

| Cadence | Agents |
|---------|--------|
| **Daily** | 00–06 (+ optional 07 / 08) |
| **Weekly** (recommended) | **`run 09a`** (model) + **`run 09b`** (device) — journey stability |
| **Weekly** (optional) | **`run 12`** |

**09B** and **09A** are independent. **09B** reads model files **09A** maintains; bootstrap once with **`run 09a`** if files are missing.

## Document paths

| Artifact | Path | Owner |
|----------|------|-------|
| Model | `Document/09a-behavioral-flow-modeling/` | **09A** |
| Report | `Document/09b-behavioral-flow-testing/BEHAVIORAL_FLOW_TEST_REPORT.md` | **09B** |

## Roles

| Agent | Role |
|-------|------|
| **09A** | Owns `RUNTIME_STEPS.md` and journey **definitions** in `RUNTIME_JOURNEYS.md` |
| **09B** | **Executes** journeys on device/emulator; owns `BEHAVIORAL_FLOW_TEST_REPORT.md` |
| **06** | `flutter test` at repo root — pre-flight gate for **09B** |
| **04** | Fixes app bugs found by **09B** |

## Execution tiers

| Tier | Method | When |
|------|--------|------|
| **A** | `flutter test integration_test -d <device>` | When tests exist |
| **B** | Guided manual on device | Default / weekly |

## How agent 09b picks journeys (does not auto-detect “most used”)

**09B** reads **`Document/09a-behavioral-flow-modeling/RUNTIME_JOURNEYS.md`** only. Importance is **pre-tagged by 09A** (`Priority`, `release_blocker`, `usage_signal`, `PRD` link). There is no in-app analytics probe during **`run 09b`**.

### Default selection (`run 09b` / `run 09b weekly`)

Include every journey where:

- **`release_blocker: yes`**, or
- **`Priority: P0`**

Exclude **`Status: deprecated`** steps/journeys. Sort execution order:

1. **`usage_signal: crash_hotspot`** or **`validation_p0`** first (fix regressions)
2. **`must_prd`** + **`analytics_top`**
3. Remaining P0 / release_blocker

### Optional boosts (same weekly run)

| Input | Effect on selection |
|-------|---------------------|
| `Document/05-validation/VALIDATION_REPORT.md` | Add P0 modules called out as Critical |
| `Document/08-feedback-iteration/` latest report | Add **RT-xxx** named under crashes / top paths |
| `Document/Feedback/analytics.md` | Prefer journeys tagged **`analytics_top`** (tags come from last **09A**) |
| User: **`run 09b full`** | All active journeys in model |
| User: **`run 09b learner`** (example) | Filter **Tags** column only |

### Scope modes

| User says | Journeys executed |
|-----------|-------------------|
| `run 09b weekly` (default) | P0 + release_blocker |
| `run 09b P0` | Same as weekly default |
| `run 09b full` | All non-deprecated **RT-xxx** |
| `run 09b crash` | **RT-xxx** from **08** / Feedback + related P0 |
| `run 09b <module>` | **Tags** match module name |

### When tags are wrong or stale

Report section **Model freshness**: list journeys that look outdated vs **04** Done UI or missing **usage_signal**. Recommend **`run 09a`** — **09B** does not edit Priority or usage fields.

## Model staleness

If `RUNTIME_STEPS.md` / `RUNTIME_JOURNEYS.md` changelog is older than recent **04** UI work in the same module:

- **Warn** in report; recommend **`run 09a`**
- **Do not** hard-stop **09B** unless user requires fresh model same day

## Finding routing

| Gap | Route |
|-----|--------|
| Missing step/journey | User schedules **09A** |
| App bug | **04** |
| Test gap | **06** |
| Production crash context | **08** → may inform **09B** / **09A** |

## What agent 09b does not do

- Define or edit step/journey catalogs (**09A**)
- Replace **06** or skip **`flutter test`**
- Auto-run **07** after Pass
