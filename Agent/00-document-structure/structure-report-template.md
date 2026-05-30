# Document structure setup report

| Field | Value |
|-------|-------|
| Date | [YYYY-MM-DD HH:MM] |
| Agent | 00-document-structure |
| Project root | [absolute or relative path] |

## Created

| Path | Status (created / already existed) |
|------|-------------------------------------|
| Document/ | |
| Document/Requirements/ | |
| Document/06-automated-testing/ | |
| Document/07-deployment/ | |
| Document/Feedback/ | |
| Document/08-feedback-iteration/ | |
| Document/09a-behavioral-flow-modeling/ | |
| Document/09b-behavioral-flow-testing/ | |
| Document/10-workspace-sync/ | |
| Document/11-repository-check-in/ | |
| Document/12-doc-consolidation-health/ | |
| [repeat per manifest row] | |

## Notes

- [Any folders skipped, errors, or user overrides]

## Next step

**Daily pipeline**

1. Paste requirement `.docx` into `Document/Requirements/`.
2. **`run 01 <filename>.docx`** → `PRD-<basename>.md` + `ACTIVE.md`.
3. **`run 02`** → `ARCHITECTURE.md`.
4. **`run 03`** → `EXECUTION_PLAN.md`.
5. **`run 04`** → `lib/` / `test/`.
6. **`run 05`** → `VALIDATION_REPORT.md`.
7. **`run 06`** → `TEST_PLAN-<basename>.md` per PRD + `REGRESSION.md` + `test/`.

**Release (when ready)**

8. **`run 07`** → `Document/07-deployment/DEPLOYMENT.md` + build/deploy (default: debug Android; Firestore rules only if pending/changed; **`run 07 apple`** for Apple).

**Optional (feedback)**

9. **`run 08`** → `Document/08-feedback-iteration/` + `Document/Feedback/` inputs.

**Independent (user asks — not in daily 00–06)**

- **`run 10`** → `Document/10-workspace-sync/WORKSPACE_SYNC_REPORT.md` (git + continuity)
- **`run 11`** → `Document/11-repository-check-in/REPOSITORY_CHECKIN_REPORT.md` (commit/push)
- **`run 09a`** + **`run 09b`** → weekly journey model + device testing
- **`run 12`** → merge PRDs + test plans → `APPLICATION_HEALTH_REPORT.md`
