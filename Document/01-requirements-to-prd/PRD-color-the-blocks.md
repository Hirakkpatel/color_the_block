# Color the Blocks — Product Requirements Document

| Field | Value |
|-------|-------|
| Version | 1.0 |
| Status | Draft |
| Last updated | 2026-05-30 |
| Source | Document/Requirements/mock-ui/ (user-specified; no `.docx` provided) |

---

## 1. Executive summary

**Color the Blocks** is a minimalist mobile puzzle game where players fill a grid with colors to match numbered group clues. V1 is a single-screen experience: one 3×3 puzzle, a five-color palette, undo/hint/restart controls, and a win celebration when every cell is filled. The product targets casual puzzle players who want a quick, tactile session without accounts or progression systems.

## 2. Product vision

Deliver a clean, focused puzzle interface where the colorful grid is the hero. Gameplay should feel playful but refined, with generous whitespace, clear affordances, and snappy micro-interactions.

**This product is not:**

- A multi-level campaign or level editor (V1)
- An online multiplayer or social game
- A monetized hints/IAP store (V1)
- A full Sudoku-style constraint solver with strict group-size validation (V1 uses simplified win detection)

## 3. Goals and success metrics

### 3.1 Primary goals

- Ship a playable single-screen puzzle on mobile (Flutter)
- Match the visual and interaction design in the mock UI
- Provide undo, limited hints, and restart without losing clarity

### 3.2 Success metrics (V1)

- Player can complete the starter puzzle without confusion
- All primary controls (color select, cell tap, undo, hint, restart) work reliably
- UI matches mock tokens (palette, spacing, typography hierarchy)

### 3.3 Non-goals (V1)

- Multiple puzzles or difficulty progression
- Persistent save / resume across sessions
- Dark mode (mock defines tokens but V1 ships light theme only)
- Strict validation that colored regions exactly match numbered group sizes
- Leaderboards, analytics, or backend sync

## 4. Target users

**Casual puzzle player** — wants a short mental break, understands tap-to-fill mechanics, values undo when experimenting with colors.

## 5. Core concepts and terminology

| Term | Definition |
|------|------------|
| Cell | One square on the puzzle grid; may hold a clue number and/or a player-chosen color |
| Clue number | A digit on a cell indicating the size of the connected group (full group logic deferred V1+) |
| Color index | One of five palette colors (0–4) applied to empty or filled cells |
| Selected color | The palette color currently active for painting cells |
| History | Stack of prior grid states for undo |
| Hint | Automated fill of one strategic empty cell; limited count (3 per puzzle) |

## 6. Functional requirements

### 6.1 Puzzle grid

**Purpose:** Core play surface where users apply colors to cells.

| ID | Requirement | Priority | Notes |
|----|-------------|----------|-------|
| FR-001 | Display a 3×3 grid of tappable cells | Must | Starter puzzle layout from mock |
| FR-002 | Show clue numbers on designated cells (3 at top-left, 2 center, 4 bottom-right) | Must | Fixed initial puzzle |
| FR-003 | Tap a cell to apply the selected palette color | Must | |
| FR-004 | Tap a cell that already has the selected color to clear it (set empty) | Must | Toggle behavior |
| FR-005 | Empty cells use a distinct empty background; filled cells show palette color | Must | |
| FR-006 | Clue numbers remain visible on colored cells with readable contrast | Must | White text + shadow on fill |

### 6.2 Color palette

**Purpose:** Let the player choose which color to paint.

| ID | Requirement | Priority | Notes |
|----|-------------|----------|-------|
| FR-007 | Display five circular color swatches | Must | Coral, emerald, sky blue, purple, magenta |
| FR-008 | One swatch is visually selected (border + elevation) | Must | Default: first color |
| FR-009 | Tap a swatch to change selected color | Must | |

### 6.3 Game controls

**Purpose:** Support experimentation and recovery.

| ID | Requirement | Priority | Notes |
|----|-------------|----------|-------|
| FR-010 | **Undo** restores the previous grid state | Must | Disabled when no history |
| FR-011 | **Hint** fills one adjacent empty cell near a numbered cell | Must | Starts with 3 hints |
| FR-012 | Decrement hint count when a hint is used | Must | |
| FR-013 | Disable hint button when hints remaining is 0 | Must | |
| FR-014 | **Restart** resets grid, history, hints (back to 3), and win state | Must | |

### 6.4 Win state

**Purpose:** Confirm puzzle completion.

| ID | Requirement | Priority | Notes |
|----|-------------|----------|-------|
| FR-015 | When every cell has a color, show a win message | Must | Simplified: all cells filled |
| FR-016 | Win banner copy: celebratory “You Win!” message | Must | |
| FR-017 | Undo after win clears win banner | Must | |

### 6.5 App shell

**Purpose:** Single-page presentation.

| ID | Requirement | Priority | Notes |
|----|-------------|----------|-------|
| FR-018 | Show title “Color the Blocks” and subtitle “Match the numbered groups” | Must | |
| FR-019 | Single screen only — no navigation stack or menus | Must | |
| FR-020 | Mobile-friendly touch targets (≥ 48dp for swatches and cells) | Should | |

## 7. Data model

| Entity | Fields | Notes |
|--------|--------|-------|
| Cell | `colorIndex` (int?, null = empty), `clueNumber` (int?, null = no clue) | Immutable clue on init |
| Grid | 3×3 matrix of Cell | |
| GameSession | grid, selectedColorIndex, history (list of grids), hintsRemaining, showWin | In-memory only V1 |

**Initial puzzle (clues only, colors empty):**

| Row, Col | Clue |
|----------|------|
| 0, 0 | 3 |
| 1, 1 | 2 |
| 2, 2 | 4 |

## 8. User flows and screens

**UI design:** See [UI_SPEC-color-the-blocks.md](UI_SPEC-color-the-blocks.md) in this folder (from `Document/Requirements/mock-ui/`).

### 8.1 Game screen (SCR-001)

**Purpose:** Play the puzzle on one page.

**Behavior:**

- Vertical layout: header → grid card → palette → control row → win banner (conditional)
- Cell tap paints or clears using selected color; triggers win check
- Undo / Hint / Restart behave per §6.3
- Win banner appears below controls when all cells filled

## 9. Product rules and constraints

| ID | Rule |
|----|------|
| R-001 | Hint must not exceed 3 uses per puzzle session until restart |
| R-002 | Undo stack is cleared on restart |
| R-003 | Clue numbers on initial cells must not be editable by the player |
| R-004 | V1 win condition is “all cells filled” — not full group-size validation |
| R-005 | No network required; all state is local |

## 10. Tag / taxonomy system

N/A — not applicable for V1.

## 11. Technical and platform notes

- **Platform:** Flutter mobile (Android primary; iOS supported by Flutter project)
- **Offline:** Fully offline, no persistence required V1
- **Reference UI:** React mock at `Document/Requirements/mock-ui/Mobile game UI design/`

## 12. Open questions and assumptions

### Assumptions

- User accepts mock UI + Guidelines as requirement source because no `.docx` was provided
- Simplified win check (all filled) matches V1 mock behavior
- Light theme only for V1

### Open questions

- Should V2 enforce numbered group connectivity and exact group sizes?
- Should hints use puzzle logic vs. current “adjacent empty cell” heuristic?
- Are additional puzzles or level select planned post-V1?

## 13. Traceability

| PRD section | Source |
|-------------|--------|
| §1–2 Vision | `mock-ui/.../guidelines/Guidelines.md` — Aesthetic Stance |
| §6 Grid & controls | `mock-ui/.../src/app/App.tsx` — game logic |
| §6 Palette | `mock-ui/.../src/app/App.tsx`, `theme.css` — game colors |
| §8 Screen | `mock-ui/.../src/app/App.tsx` — layout structure |
| §9 R-004 | `Guidelines.md` — Game Mechanics (simplified win note) |
| §11 | `Guidelines.md`, mock README (Figma link) |
