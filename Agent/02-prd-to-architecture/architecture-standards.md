# Architecture standards (Agent 02)

## Scope

- Produce **`Document/02-prd-to-architecture/ARCHITECTURE.md`** only — no application code.
- Architecture must cover **all PRDs in scope** (see SKILL Step 1).
- Stack and libraries come from the **PRD(s)** or existing repo — do not assume a fixed Firebase project or product domain.

## PRD sources (priority)

1. **`Document/01-requirements-to-prd/ACTIVE.md`** — list of PRD paths in scope (default).
2. User-named PRDs in the invocation (e.g. `run 02 payments onboarding`).
3. **`Document/12-doc-consolidation-health/PRD.md`** — only if listed in ACTIVE or user says use merged PRD.

For each `PRD-<basename>.md`, read matching **`UI_SPEC-<basename>.md`** in the same folder when the file exists.

## Scope mapping

| PRD priority | Architecture treatment |
|--------------|------------------------|
| Must | Full components, use cases, screens |
| Should | Specified; note if V1 stretch |
| Could | Post-V1 / phase backlog only |
| Won't / §3.3 non-goals | Excluded from V1 phases |

## IDs and traceability

- **ADR-001**, … for decisions.
- §11 matrix: every **Must** `FR-*` from **each** PRD in scope maps to architecture sections.
- Carry PRD §12 open questions forward — do not invent product behavior.

## Default stack (Flutter repo only when PRD silent)

| Layer | Default |
|-------|---------|
| Language | Dart (match `pubspec.yaml`) |
| UI | Flutter Material 3 |
| Layout | `lib/screens/`, `lib/widgets/` |
| State | Per PRD or existing code patterns |

Override when PRD or `lib/` specifies otherwise.

## Outputs

| File | Location |
|------|----------|
| `ARCHITECTURE.md` | `Document/02-prd-to-architecture/ARCHITECTURE.md` |

Overwrite on full regeneration from the same PRD set. On PRD updates, merge architecture changes and bump version / last-updated.
