# Requirements → PRD — Standards (Agent 01)

## Scope

- Read **one** user-named **Word `.docx`** under `Document/Requirements/` unless the user explicitly asks to merge multiple sources.
- Do not read other files in `Document/Requirements/` (including `mock-ui/`) as requirement text unless the user names them.
- Do not invent requirements; record gaps in PRD §12 as open questions.

## Requirement IDs

| Prefix | Use |
|--------|-----|
| `FR-###` | Functional requirements |
| `R-###` | Product rules and constraints |

Number sequentially within the PRD. Do not reuse IDs for different meanings in the same document.

## Priority

| Label | Meaning |
|-------|---------|
| **Must** | V1 core — ship blocker |
| **Should** | V1 if feasible |
| **Could** | Later release |
| **Won't** | Explicit non-goal (belongs in §3.3, not as Must) |

## Source fidelity

- Preserve product-defining wording (vision, philosophy, rules) from the source file.
- Normalize lists and tables for readability only.
- Do not add implementation stack, libraries, or code structure unless the requirement document states them.

## Mock UI

When `Document/Requirements/mock-ui/` exists (optional):

- Use it for layout, tokens, copy, and screen inventory in `UI_SPEC-<basename>.md`.
- Mock may be React/web or images — treat as **visual reference for Flutter**, not a code port target.
- Cross-check mock vs requirement doc; conflicts go to PRD §12.

## Outputs

| File | Location |
|------|----------|
| `PRD-<basename>.md` | `Document/01-requirements-to-prd/PRD-<basename>.md` |
| `TEST_PLAN-<basename>.md` | Created by agent **06** (same basename) — input to agent **12** merge |
| `UI_SPEC-<basename>.md` | Same folder — when `Document/Requirements/mock-ui/` is present or user requests UI spec |

Never overwrite a different `PRD-*.md` when processing a new requirement file.

## Traceability

PRD §13 must cite the **exact** source filename and section headings from the user-named requirement file. If mock-ui was used, list which screens/assets were referenced.
