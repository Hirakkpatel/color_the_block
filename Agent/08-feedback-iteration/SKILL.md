---
name: feedback-iteration
description: >-
  Agent 08 — aggregates production feedback into FEEDBACK_REPORT and
  ITERATION_BACKLOG under Document/08-feedback-iteration/. Use run 08, 08,
  run 07 to 08, or after Feedback/ inputs. Routes fixes to agents 01–07, 09A, 09B;
  report only, no code edits.
---

# Feedback + iteration agent (08)

Closes the **production feedback loop**: analytics, bugs, behavior insights, and **pipeline (PROC/AI)** improvements → prioritized backlog with **agent routing**. Does **not** change `lib/`, PRDs, or code directly.

Canonical skill: `Agent/08-feedback-iteration/`. Cursor stub: `.cursor/skills/feedback-iteration/`.

## Repository layout

| Path | Contents |
|------|----------|
| **`Document/Feedback/`** | User inputs — notes, analytics paste, crashes (optional) |
| `Document/07-deployment/DEPLOYMENT.md` | Shipped version(s) §4, last run §9 |
| `Document/01-requirements-to-prd/ACTIVE.md` | PRD scope |
| `PRD-<basename>.md`, `UI_SPEC-<basename>.md` | Requirements baseline |
| `Document/02-prd-to-architecture/ARCHITECTURE.md` | Design reference |
| `Document/03-task-breakdown/EXECUTION_PLAN.md` | Done vs remaining work |
| `Document/05-validation/VALIDATION_REPORT.md` | Open / recurring findings |
| `Document/06-automated-testing/REGRESSION.md` | Regression status |
| `Document/06-automated-testing/TEST_PLAN-<basename>.md` | Coverage gaps |
| `Document/12-doc-consolidation-health/APPLICATION_HEALTH_REPORT.md` | Optional portfolio view |
| **`Document/08-feedback-iteration/FEEDBACK_REPORT-<id>.md`** | **Output** — period report |
| **`Document/08-feedback-iteration/ITERATION_BACKLOG.md`** | **Output** — living backlog |
| [feedback-standards.md](feedback-standards.md) | Categories, routing, privacy |

Create `Document/08-feedback-iteration/` and `Document/Feedback/` if missing.

**Pre-release:** run on planning artifacts only (PROCESS + checklist); §3 analytics may be “no data yet”.

## Invocation

Trigger phrases: **`run 08`**, **`08`**, **`agent 08`**, **`feedback iteration`**, **`process Feedback`**.

| User says | Action |
|-----------|--------|
| `run 08` | New or updated report + refresh **ITERATION_BACKLOG.md** |
| `run 07 to 08` | Continue after deploy in same session |
| `run 08 pre-release` | Baseline / checklist mode (no production analytics) |
| “Execute IT-001” | Route user to agents in item’s **Agent route** — do not auto-run pipeline |

Do **not** require skill name `feedback-iteration`.

## Outputs

| Output | Location |
|--------|----------|
| Feedback report | **`Document/08-feedback-iteration/FEEDBACK_REPORT-<YYYYMMDD>-<nn>.md`** (or update latest per user) |
| Iteration backlog | **`Document/08-feedback-iteration/ITERATION_BACKLOG.md`** (single living file) |
| Feedback README | **`Document/Feedback/README.md`** (create from [feedback-folder-readme-template.md](feedback-folder-readme-template.md) if missing) |

Do **not** write `FEEDBACK_REPORT.md` or `ITERATION_BACKLOG.md` at repo root.

Optional: propose edits to `Agent/**/SKILL.md` for `PROC` / `AI` items — apply only if user approves.

## Workflow

```
- [ ] Step 1: Collect inputs for reporting period
- [ ] Step 2: Synthesize analytics & behavior (PRD-aligned metrics)
- [ ] Step 3: Triage bugs and enhancements
- [ ] Step 4: AI / process improvement suggestions
- [ ] Step 5: Cross-check PRD ↔ production reality
- [ ] Step 6: Write FEEDBACK_REPORT
- [ ] Step 7: Update ITERATION_BACKLOG.md with agent routing
- [ ] Step 8: Recommend next pipeline run (opt-in)
```

### Step 1: Collect inputs

- List files under **`Document/Feedback/`** (create folder + README if absent).
- Read latest release from **`Document/07-deployment/DEPLOYMENT.md`** §4 / §9.
- Pull **`VALIDATION_REPORT.md`**, **`REGRESSION.md`**, **`TEST_PLAN-*.md`**, deploy notes.
- If no production data: **baseline / pre-production** mode — focus on **PROC** + planned metrics.

Suggested layout:

```text
Document/Feedback/
├── README.md
├── notes.md
├── analytics.md
├── crashes.md
└── play-console.md
```

### Step 2: Analytics & behavior

Interpret through **PRD success metrics** (§3.2), not vanity metrics. Form **`BEH`** hypotheses; avoid causation claims without data. See [feedback-standards.md](feedback-standards.md).

### Step 3: Triage bugs & enhancements

| Type | Criteria |
|------|----------|
| `BUG` | Contradicts Must PRD or crash/data loss |
| `ENH` | New behavior; may need PRD §6 update |
| `UX` | Works but high friction |

Assign **`FB-xxx`**, severity P0–P3, link **`FR-*`** when applicable.

### Step 4: AI / process improvements

Inspect agent pipeline: recurring validation findings, missing tests per FR, deploy friction, doc drift. Assign **`AI-xxx`** or **`PROC`**.

### Step 5: PRD ↔ production drift

| Drift | Route |
|-------|--------|
| Feature conflicts with non-goals | **01** (defer or PRD change) |
| Open question resolved by usage | **01** §12 update |
| Architecture inadequate | **02** |

### Step 6: Write feedback report

Use [feedback-report-template.md](feedback-report-template.md) → **`Document/08-feedback-iteration/FEEDBACK_REPORT-<id>.md`**.

### Step 7: Update iteration backlog

Use [iteration-backlog-template.md](iteration-backlog-template.md) → **`Document/08-feedback-iteration/ITERATION_BACKLOG.md`**.

Each **`IT-xxx`** must include: **Type**, **Priority**, **Agent route**, **Acceptance criteria**, **Status**.

| Situation | Start with |
|-----------|------------|
| Wrong product spec | **01** |
| Structural change | **02** |
| New tasks | **03** |
| Implementation | **04** |
| Verify fix | **05** |
| Tests | **06** |
| Ship fix | **07** |
| Runtime / crash | **09A** (`Document/09a-behavioral-flow-modeling/`) → **09B** |
| Next learning cycle | **08** |

### Step 8: Next agents (opt-in)

Tell the user: top **`IT-xxx`** items, first agent to invoke, suggested cadence (e.g. weekly / after each release).

**Default: stop.** Do **not** auto-run **01–07** unless the user asks (`run 08 to 04`, “execute IT-001”, etc.).

## When to run

| Trigger | Scope |
|---------|--------|
| ~7 days after first deploy | Short report |
| Each new production **versionCode** | Full report for that version |
| New files in **`Document/Feedback/`** | Ad-hoc triage |
| Recurring validation **Fail** | **PROC** + **BUG** focus |
| Monthly | Full metrics review |

Agent **07** may note “schedule **08**” in **`DEPLOYMENT.md`** §9.

## What not to do

- Do not add analytics SDKs without user approval
- Do not edit `lib/`, `test/`, or PRDs directly — backlog and route only
- Do not write reports at repo root
- Do not commit unless user asks
- Do not leak PII into reports

## Pipeline position

| Step | Agent | Output |
|------|-------|--------|
| 7 | `07-deployment` | `DEPLOYMENT.md` |
| 8 | **This agent** | `FEEDBACK_REPORT-*.md`, `ITERATION_BACKLOG.md` |
| → | **01–07**, **09B** | Per `IT-xxx` route |

## Example invocations

- **`run 08`**
- **`run 07 to 08`**
- “Process **Document/Feedback/**”
- “What should we improve next?”
- `@Agent/08-feedback-iteration/SKILL.md`
