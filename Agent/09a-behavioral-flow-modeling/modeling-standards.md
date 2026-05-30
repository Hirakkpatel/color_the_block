# Behavioral flow modeling standards (agent 09A)

## Independence

Agent **09A** is **not** part of the daily **01 → 06** pipeline and is **not** required before agent **09B** on the same day.

| Cadence | Agents |
|---------|--------|
| **Daily** | 00 → 01 → 02 → 03 → 04 → 05 → 06 (→ 07 / 08 when you choose) |
| **Weekly** (recommended) | **`run 09a`** + **`run 09b`** — user journey stability |
| **Weekly** (optional) | **`run 12`** — portfolio doc + code health |

**09A** and **09B** are independent siblings (like **12**). Run both weekly; order is flexible.

## Document paths

| Artifact | Path | Owner |
|----------|------|-------|
| Step catalog | `Document/09a-behavioral-flow-modeling/RUNTIME_STEPS.md` | **09A** |
| Journeys | `Document/09a-behavioral-flow-modeling/RUNTIME_JOURNEYS.md` | **09A** |
| Stability report | `Document/09b-behavioral-flow-testing/BEHAVIORAL_FLOW_TEST_REPORT.md` | **09B** only |

Agent **09B** must not redefine steps or journeys; it updates **Last result** on journeys only.

## Purpose

Own the **runtime behavior model** for weekly journey stability. Does not run the app on device.

## Step catalog schema

| Column | Required | Description |
|--------|----------|-------------|
| **Step ID** | yes | `S-001`, … — never reuse |
| **Module** | yes | From PRD/architecture |
| **Current state** | yes | Exact UI moment |
| **User action** | yes | Tap, swipe, type, back |
| **Next state** | yes | Resulting UI moment |
| **Notes** | yes | User intent |
| **Risk tags** | optional | `RP-01` … |
| **Precondition** | optional | Setup data |
| **Status** | optional | `active` / `deprecated` |

## Journey schema

| Field | Description |
|-------|-------------|
| **Journey ID** | `RT-001`, … |
| **Steps** | `S-012 → S-013` |
| **PRD** | `FR-xxx` link — ties journey to requirement priority |
| **Priority** | P0–P3 (see **Journey importance** below) |
| **release_blocker** | `yes` / `no` — ship-risk if this journey fails |
| **usage_signal** | Why this journey matters for users (see below) |
| **Pass criteria** | Observable success |
| **Tier** | A automated / B manual (**09B**) |
| **Last result** | **09B** only |

## Journey importance (09A assigns; 09B reads)

Agent **09B** does **not** guess importance from the app at runtime. **09A** tags each `RT-xxx` when building or refreshing the model; **09B** filters on those tags (default weekly: **P0** and **`release_blocker: yes`**).

### How 09A decides Priority and release_blocker

Score each candidate journey; highest signals win **P0** + **release_blocker: yes**.

| Signal | Source | Typical tag |
|--------|--------|-------------|
| **Must-have feature** | `PRD-*.md` requirement **Must** / V1 core **FR-xxx** | P0, release_blocker |
| **Validation gap** | `Document/05-validation/VALIDATION_REPORT.md` — Critical / P0 open items | P0 for affected module |
| **Regression anchor** | `REG-xx` in `Document/06-automated-testing/` tied to user-visible flow | P0–P1 |
| **High-risk UI** | Dialog + keyboard, async save + pop, multi-step nav (`RP-xx`) | P0–P1 |
| **Production usage** | `Document/Feedback/analytics.md` or **08** report — top screens, funnels, DAU events | P0–P1; set **usage_signal** |
| **Production crashes** | `Document/Feedback/crashes.md` or **08** — stack maps to module/route | P0; bump existing **RT-xxx** |
| **Should / Could** | PRD **Should** / **Could** | P1–P2, release_blocker no |
| **Rare / admin** | PRD **Won't** or internal-only | P3 or omit from weekly set |

### usage_signal (one line per journey)

Pick the **primary** reason the journey is in the weekly set (helps **09** report “why we ran this”):

| Value | Meaning |
|-------|---------|
| `must_prd` | Linked **Must** / V1 **FR-xxx** |
| `analytics_top` | Top funnel or screen from analytics paste (**08** / Feedback) |
| `crash_hotspot` | Crashlytics or **08** tied to this path |
| `validation_p0` | Open P0 from agent **05** |
| `risk_pattern` | High **RP-xx** teardown/nav risk |
| `regression` | Covers **REG-xx** with no integration test yet |

If analytics are **not** available yet, use **PRD Must** + **risk_pattern** + **validation_p0** only — do not invent usage ranks.

### Most-used journeys without live analytics

Until you paste metrics into **`Document/Feedback/analytics.md`**:

1. Map **Must** FRs from **ACTIVE** PRDs → one **RT-xxx** per core user goal (onboard, primary action, paywall, etc.).
2. Mark those **P0** + **`usage_signal: must_prd`**.
3. After **08** or analytics export, **09A** re-tags: frequent screens → **`analytics_top`**, may promote **Should** flows to P1.

**09B** never re-prioritizes the model — it only **selects** from existing tags. Stale or missing tags → warn in report; user runs **`run 09a`**.

## When to run 09A

| Trigger | Scope |
|---------|--------|
| **Weekly** | Refresh model for **ACTIVE** PRDs + `lib/` |
| Major PRD / UI_SPEC change | Ad hoc delta or full |
| First-time bootstrap | Before first **`run 09b`** if no model files yet |
| **09B** or **08** reports model gap | Ad hoc repair |

**Not** automatically after every agent **04** epic.

## Handoff to agent 09B

**09A** does **not** auto-invoke **09B**. User runs **`run 09b weekly`** separately.

When **09B** finds undocumented paths, report recommends **`run 09a`** — user schedules it.

## Chaining

Only when user says **`run 09a to 09b`** — same session, both agents.
