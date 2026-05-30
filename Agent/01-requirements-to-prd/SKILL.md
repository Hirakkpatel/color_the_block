---
name: requirements-to-prd
description: >-
  Agent 01 — requirements to PRD. Use when the user says run 01, agent 01, or 01
  with a .docx filename. Writes Document/01-requirements-to-prd/PRD-<basename>.md (never overwrites other PRDs). UI_SPEC when mock-ui exists.
---

# Requirements → PRD Agent

Turn **one** requirement source into **`Document/01-requirements-to-prd/PRD-<basename>.md`** (`<basename>` = filename without `.docx`). Run **`00`** first if `Document/` is missing. Agent **`06`** later adds **`TEST_PLAN-<basename>.md`** (same basename). Agent **`12`** is optional (weekly merge + health — see [alignment-with-01-06.md](../12-doc-consolidation-health/alignment-with-01-06.md)). Agent **`02`** only if you ask (e.g. **`run 01 to 02`**).

Canonical skill: `Agent/01-requirements-to-prd/`. Cursor stub: `.cursor/skills/requirements-to-prd/`.

## Repository layout

| Path | Contents |
|------|----------|
| `Agent/` | Agent definitions (this skill, templates, scripts) — **not** generated here |
| **`Document/<agent-folder>/`** | Generated outputs **per agent** (this agent: `Document/01-requirements-to-prd/`) |
| `Document/Requirements/` | User-provided requirement files and optional `mock-ui/` |

Prefer **`Document/`** already created by agent **00**. If `Document/01-requirements-to-prd/` is missing, create it before writing. Do **not** write agent 01 files directly under `Document/`.

## Invocation

Trigger phrases (same agent): **`run 01`**, **`01`**, **`agent 01`**.

The user also gives the **`.docx` filename** (basename only is enough):

- `run 01 product-brief.docx`
- `01 set-2-requirements.docx`

Do **not** require the skill name `requirements-to-prd` or a full path in the user message.

**Resolve file:**

1. Take the `.docx` basename from the user message.
2. Full path is always `Document/Requirements/<filename>`.
3. If the user says only `run 01` with no filename:
   - If exactly **one** `.docx` exists in `Document/Requirements/` (excluding `mock-ui/`), use it.
   - Otherwise list available `.docx` files and ask which one.
4. If the file is missing, stop and list `.docx` files in `Document/Requirements/`.
5. Do **not** read other requirement files unless the user explicitly asks to merge sources.

## Inputs

| Location | Contents |
|----------|----------|
| `Document/Requirements/<user-named-file>` | **Required** — Word **`.docx`** only (see Step 1) |
| `Document/Requirements/mock-ui/` | Optional — Figma export, React mock, or images for UI |
| [prd-template.md](prd-template.md) | PRD structure (required) |
| [ui-spec-template.md](ui-spec-template.md) | UI spec structure when mock-ui exists |
| [requirements-standards.md](requirements-standards.md) | Quality and ID conventions |
| [active-template.md](active-template.md) | `ACTIVE.md` structure |
| [active-standards.md](active-standards.md) | How to update `ACTIVE.md` |

## Output

| File | Location |
|------|----------|
| `PRD-<basename>.md` | `Document/01-requirements-to-prd/PRD-<basename>.md` — e.g. `brief.docx` → `PRD-brief.md` |
| `UI_SPEC-<basename>.md` | Same folder — when `mock-ui/` exists or user requests UI spec |
| `ACTIVE.md` | `Document/01-requirements-to-prd/ACTIVE.md` — PRD(s) in scope for agents **02+** |

**Naming:** `<basename>` = requirement filename without `.docx` (lowercase if user prefers; keep consistent).

**ACTIVE:** After each run, update [ACTIVE.md](ACTIVE.md) per [active-standards.md](active-standards.md) (default: **add** `PRD-<basename>.md` to the list). Agent **12** does not own ACTIVE.

Set PRD header **Source** to `Document/Requirements/<filename>`.

**Do not overwrite** other `PRD-*.md` files. Updating the **same** source: regenerate that file only, or merge sections and bump version / last-updated in **that** file only.

## Workflow

```
- [ ] Step 0: Confirm user-named requirement file
- [ ] Step 1: Extract and read that file only
- [ ] Step 2: Analyze mock-ui (if present)
- [ ] Step 3: Analyze content (vision, modules, rules, non-goals, UI)
- [ ] Step 4: Draft PRD from template
- [ ] Step 5: Draft UI_SPEC from template (if mock-ui)
- [ ] Step 6: Quality check (standards)
- [ ] Step 7: Write PRD-<basename>.md (+ UI_SPEC-<basename>.md, update ACTIVE.md)
- [ ] Step 8: Next agent — only if user asked to continue pipeline
```

### Step 0: Confirm source file

- Path must be `Document/Requirements/<filename>` as given by the user.
- Subfolder `Document/Requirements/mock-ui/` is never the primary requirement file unless the user names a file inside it.

### Step 1: Extract text (single `.docx`)

Requirements are **always Word `.docx`** in `Document/Requirements/`. Run:

```powershell
powershell -ExecutionPolicy Bypass -File "Agent/01-requirements-to-prd/scripts/extract-requirements.ps1" -File "<filename>"
```

Use only the **basename** if the user gave a full path (e.g. `Document/Requirements/brief.docx` → `-File "brief.docx"`).

- **Legacy `.doc`:** Stop and ask the user to Save As `.docx` in Word (script does not read `.doc`).
- If the script fails, unzip the `.docx` manually and read `word/document.xml` (`//*[local-name()="t"]` nodes).

Do not invent requirements. If unreadable, stop and report what is missing.

### Step 2: Analyze mock-ui

If `Document/Requirements/mock-ui/` exists:

1. Discover structure (e.g. `src/app/App.tsx` for Figma Make exports, or image/PDF assets).
2. Follow [ui-spec-template.md](ui-spec-template.md) for **`Document/01-requirements-to-prd/UI_SPEC-<basename>.md`**.
3. Map screens to PRD §8; design tokens for Flutter theme targets.
4. Cross-check mock vs requirement file; conflicts → PRD §12 open questions.

If mock-ui is absent, skip `UI_SPEC-<basename>.md` unless the user asked for UI spec from the requirement doc alone.

### Step 3: Analyze

From the **single** source file (and mock-ui if present), extract:

- Product vision and explicit “not” statements
- Goals, success metrics, V1 non-goals
- Target users / personas
- Core concepts and terminology
- Modules, features, fields, actions, rules
- Screens / flows (align with `UI_SPEC-<basename>.md` when present)
- Taxonomies if stated
- Ambiguity → **open questions**, not fabricated specs

Follow [requirements-standards.md](requirements-standards.md) for IDs and priority.

### Step 4: Draft PRD

Follow [prd-template.md](prd-template.md). Functional: `FR-001`, … Rules: `R-001`, …

### Step 5: Draft UI spec

When mock-ui exists, follow [ui-spec-template.md](ui-spec-template.md) before writing files.

### Step 6: Quality check

- [ ] Every major module in the source appears in PRD §6 or §8
- [ ] V1 non-goals in §3.3, not smuggled into Must
- [ ] Future items are Could/Won't, not Must
- [ ] §13 traceability references **only** the user-named file (+ mock-ui screens if used)
- [ ] PRD §8 references `UI_SPEC-<basename>.md` when mock-ui exists
- [ ] UI spec lists **all** screens found in mock-ui (no fixed screen count)
- [ ] No implementation code unless the requirement document specifies tech

### Step 7: Write outputs

Write `Document/01-requirements-to-prd/PRD-<basename>.md`. Write `UI_SPEC-<basename>.md` when applicable. Update **`ACTIVE.md`** (add this PRD to scope unless user said **replace active**).

Tell the user:

- Full paths written (under `Document/01-requirements-to-prd/`)
- Source file: `Document/Requirements/<filename>`
- Output basename, UI spec yes/no, and ACTIVE update
- Open question count (if any)
- **Agent 12** is **optional** and **independent** — merge all PRDs + test plans + health report (`run 12`); not required before **`run 02`**

### Step 8: Next agent (opt-in only)

**Default: stop after agent 01.** Do not auto-run agent 02.

Continue only if the user asked to run the pipeline (e.g. **`run 01 to 02`**, “01 through 03”, “PRD and architecture”):

1. Read [Agent/02-prd-to-architecture/SKILL.md](../02-prd-to-architecture/SKILL.md)
2. Agent **02** uses PRD(s) from **ACTIVE.md** or paths the user named → `Document/02-prd-to-architecture/ARCHITECTURE.md`

## What not to do

- Do not read unnamed files in `Document/Requirements/`
- Do not skip unreadable sources silently
- Do not add features unsupported by the source (use open questions)
- Do not create extra markdown unless the user asks
- Do not run git commit unless the user asks
- Do not auto-chain to agent 02 unless the user requested it

## Pipeline position

| Step | Agent | Output |
|------|-------|--------|
| 1 | **This agent** | `Document/01-requirements-to-prd/PRD-<basename>.md`, optional `UI_SPEC-<basename>.md` |
| 12 | `12-doc-consolidation-health` | Optional: merge + `APPLICATION_HEALTH_REPORT.md` |
| 2 | `02-prd-to-architecture` | Reads PRD(s) from **ACTIVE** or user-named paths |
| 3 | `03-task-breakdown` | `Document/03-task-breakdown/EXECUTION_PLAN.md` |
| 4 | `04-code-generation` | `lib/`, `test/` |
| 5+ | See [Agent/README.md](../README.md) | Reports, deploy, etc. |
