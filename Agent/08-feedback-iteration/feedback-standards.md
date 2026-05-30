# Feedback & iteration standards (agent 08)

## Document paths

| Artifact | Path |
|----------|------|
| User feedback inputs | `Document/Feedback/` |
| Period report | `Document/08-feedback-iteration/FEEDBACK_REPORT-<id>.md` |
| Living backlog | `Document/08-feedback-iteration/ITERATION_BACKLOG.md` |
| Deploy context | `Document/07-deployment/DEPLOYMENT.md` |
| PRDs | `Document/01-requirements-to-prd/PRD-<basename>.md` |
| Validation | `Document/05-validation/VALIDATION_REPORT.md` |
| Tests | `Document/06-automated-testing/REGRESSION.md`, `TEST_PLAN-<basename>.md` |
| Plan | `Document/03-task-breakdown/EXECUTION_PLAN.md` |
| Architecture | `Document/02-prd-to-architecture/ARCHITECTURE.md` |

Do **not** use repo-root `FEEDBACK_REPORT.md`, `ITERATION_BACKLOG.md`, or `Feedback/` (legacy). Prefer **`Document/`** paths.

## Feedback sources

| Source | Type | How to ingest |
|--------|------|----------------|
| `Document/Feedback/` | Manual | Notes, screenshots, `.md` / `.txt` |
| Play Console | Crashes, ANRs, ratings | `Document/Feedback/play-console.md` |
| Firebase Crashlytics | Stack traces | `Document/Feedback/crashes.md` |
| Firebase Analytics | Events, funnels | `Document/Feedback/analytics.md` |
| Agent artifacts | Process gaps | Validation, test failures, deploy §9 |
| Personal journal | Usage reflection | `Document/Feedback/notes.md` |

Recommend minimal privacy-friendly analytics in backlog only — **do not** install SDKs without user approval.

## Categories

| Code | Meaning | Typical owner agent |
|------|---------|---------------------|
| `BUG` | Broken behavior vs PRD | 04 → 05 → 06 → 07 |
| `ENH` | New or changed capability | 01 → 02 → 03 → 04… |
| `BEH` | Usage pattern insight | 01 or 03 |
| `UX` | Usability, copy, friction | 04 |
| `TECH` | Refactor, performance, debt | 04, 02 |
| `PROC` | AI pipeline / skill improvement | Edit `Agent/xx-*/SKILL.md` (user approves) |
| `AI` | Model/prompt suggestion | PROC or docs |

## Severity

| Level | Bugs | Action |
|-------|------|--------|
| P0 | Crash, data loss, blocker | Hotfix cycle immediately |
| P1 | Major feature broken | Next iteration |
| P2 | Minor / workaround | Backlog |
| P3 | Nice-to-have | Backlog |

## ID conventions

| Type | Pattern | Example |
|------|---------|---------|
| Feedback item | `FB-001` | User-reported |
| Report ID | `FB-YYYYMMDD-nn` | Period report filename |
| Iteration item | `IT-001` | Backlog row |
| AI suggestion | `AI-001` | Process improvement |

## Privacy

- No PII in reports unless user explicitly provides it
- Prefer aggregated counts/rates over raw event dumps
- Follow PRD non-goals on tracking until explicitly approved

## Iteration loop

```mermaid
flowchart LR
  Deploy[07 Deploy] --> Usage[Production use]
  Usage --> Feedback[08 Feedback]
  Feedback --> Backlog[ITERATION_BACKLOG]
  Backlog --> Agents[01-07 / 09b as needed]
  Agents --> Deploy
```

## Metrics (PRD-aligned, not vanity)

Derive metrics from **PRD §3.2 success criteria** for the active product — examples:

| Example metric | Why it might matter |
|----------------|---------------------|
| Core workflow completion rate | Primary outcome |
| Session / task funnel | Engagement |
| Error or abandon rate | Friction |
| Feature adoption | New capability uptake |

Do not invent product-specific metrics (e.g. “daily closure”) unless they appear in the PRD.

## Agent 12 (relationship)

| Agent | Role |
|-------|------|
| **08** | Production feedback + iteration backlog |
| **12** | Portfolio merge + health (optional, independent) |

**08** may reference **12** `APPLICATION_HEALTH_REPORT.md`; **12** does not replace **08**.
