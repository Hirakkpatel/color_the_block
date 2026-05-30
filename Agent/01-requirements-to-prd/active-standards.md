# ACTIVE.md standards (Agent 01)

## Location

`Document/01-requirements-to-prd/ACTIVE.md`

## Purpose

Tells agents **02+** which PRD file(s) define **current implementation scope**. Agent **12** does not maintain this file.

## Default after `run 01 <file>.docx`

- **Default:** Add `PRD-<basename>.md` to the list (do not remove other entries unless the user said **replace active**).
- Agent **06** may later add **`TEST_PLAN-<basename>.md`** for the same basename — that file stays even if ACTIVE later narrows to new work only.
- **`run 01 <file> replace active`:** List contains only the new `PRD-<basename>.md`.

## Multiple PRDs (daily path — no 12 required)

If the user will implement from **several** requirement docs, keep **multiple lines** in ACTIVE — one per `PRD-*.md`. Agents **02–06** use ACTIVE; **do not** require **`run 12`** for daily work.

## Agent 12 (optional — portfolio)

**12** merges **all** `PRD-*.md` and **all** `TEST_PLAN-*.md` (from **01** / **06**) for health — independent of ACTIVE. Typical: **`run 12`** weekly.

Pairing: `PRD-<basename>.md` ↔ `TEST_PLAN-<basename>.md` (same basename as **`run 01`**). See `Agent/12-doc-consolidation-health/alignment-with-01-06.md`.

## Optional: merged PRD in ACTIVE

If the user wants **`run 02`** on the merged spec, they may add `Document/12-doc-consolidation-health/PRD.md` to ACTIVE (manually or via agent **01**). Agent **12** does not write ACTIVE.
