# Doc consolidation standards (Agent 12)

## Scope

Merge **documentation only** into `Document/12-doc-consolidation-health/`:

| Output | Sources |
|--------|---------|
| **PRD.md** | All `Document/01-requirements-to-prd/PRD-*.md` (exclude legacy lone `PRD.md` unless user includes it) |
| **TEST_PLAN.md** | All `Document/06-automated-testing/TEST_PLAN-*.md` |

Do not read `Document/Requirements/` `.docx` (agent **01**). Basename pairing with **01** / **06**: see [alignment-with-01-06.md](alignment-with-01-06.md).

## PRD merge rules

1. **≥ 1** source PRD; if only one, consolidate into **PRD.md** with note in **MERGE_REPORT.md**.
2. Preserve intent; do not invent features.
3. **FR / R ID collisions:** prefix with source slug (e.g. `payments-FR-001`) or renumber — document in **MERGE_REPORT.md**.
4. **Conflicts** (contradictory Must): list in PRD §12 and **MERGE_REPORT.md** — do not silently pick a winner.
5. **Non-goals:** union; flag conflicts.
6. **Header `Source`:** list all merged paths and original requirement filenames from each PRD header.

## Test plan merge rules

1. Merge every `TEST_PLAN-<basename>.md` where matching `PRD-<basename>.md` exists; include orphan test plans with note.
2. Preserve **FR-*** / test file references; prefix IDs if collisions (same scheme as PRD or `basename-FR-001`).
3. Combine §3 PRD coverage matrices per source into one master matrix in merged **TEST_PLAN.md**.
4. Pull **REG-*** from each plan §7 and from **REGRESSION.md** into merged §7 (dedupe).
5. Do not delete per-source `TEST_PLAN-*.md`.

## Merge report

Write **MERGE_REPORT.md** with PRD sources, test-plan sources, ID scheme, conflicts, orphans.

## What not to do

- No merge of `UI_SPEC-*.md` in v1 (future)
- No code changes
- No **ACTIVE.md** updates
