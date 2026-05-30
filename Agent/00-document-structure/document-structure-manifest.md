# Document folder manifest

Agent **00** creates these paths under the project root. Names must match `Agent/<folder>/` for agents that write documents.

| Path | Purpose |
|------|---------|
| `Document/` | Root for all product docs |
| `Document/Requirements/` | User `.docx` inputs and optional `mock-ui/` |
| `Document/Feedback/` | User feedback inputs for agent 08 (notes, analytics, crashes) |
| `Document/00-document-structure/` | Agent 00 report |
| `Document/01-requirements-to-prd/` | Agent 01 — `PRD-*.md`, `UI_SPEC-*.md`, `ACTIVE.md` |
| `Document/02-prd-to-architecture/` | Agent 02 — single `ARCHITECTURE.md` |
| `Document/03-task-breakdown/` | Agent 03 — single `EXECUTION_PLAN.md` |
| `Document/04-code-generation/` | Agent 04 — notes (code lives in `lib/`) |
| `Document/05-validation/` | Agent 05 — single `VALIDATION_REPORT.md` |
| `Document/06-automated-testing/` | Agent 06 — `TEST_PLAN-<basename>.md` per PRD, `REGRESSION.md`; tests in `test/` |
| `Document/07-deployment/` | Agent 07 — `DEPLOYMENT.md`, `firestore-rules-state.json` (created on first rules/deploy) |
| `Document/08-feedback-iteration/` | Agent 08 — `FEEDBACK_REPORT-*.md`, `ITERATION_BACKLOG.md` |
| `Document/09a-behavioral-flow-modeling/` | Agent 09A — `RUNTIME_STEPS.md`, `RUNTIME_JOURNEYS.md` |
| `Document/09b-behavioral-flow-testing/` | Agent 09B — behavioral flow testing reports |
| `Document/10-workspace-sync/` | Agent 10 — workspace sync reports (independent) |
| `Document/11-repository-check-in/` | Agent 11 — check-in reports (independent) |
| `Document/12-doc-consolidation-health/` | Agent 12 — merged `PRD.md`, `TEST_PLAN.md`, `MERGE_REPORT.md`, `APPLICATION_HEALTH_REPORT.md` (optional) |

Do not create agent output files here — only directories (plus `Document/README.md` and `Document/00-document-structure/STRUCTURE_REPORT.md`).
