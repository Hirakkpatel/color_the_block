# Color the Blocks — Execution Plan

| Field | Value |
|-------|-------|
| Version | 1.0 |
| Status | Complete |
| Last updated | 2026-05-30 |
| Source architecture | Document/02-prd-to-architecture/ARCHITECTURE.md v1.0 |
| Source PRD(s) | Document/01-requirements-to-prd/PRD-color-the-blocks.md |

---

## 1. Purpose

Ordered tasks to implement the single-screen Color the Blocks puzzle in Flutter per architecture and UI spec.

## 2. How to use this plan

- Work top to bottom within each epic; respect **Dependencies**.
- Mark tasks `Done` only when **Acceptance criteria** are met.

### Size legend

| Size | Typical effort |
|------|----------------|
| **S** | ≤ 2 hours |
| **M** | 2–6 hours |

### Status values

`Todo` | `In Progress` | `Blocked` | `Done`

## 3. Epic overview

| Epic ID | Name | Tasks | Depends on | Architecture phase |
|---------|------|-------|------------|-------------------|
| E-01 | Foundation & theme | 2 | — | Phase 1 |
| E-02 | Domain & game logic | 3 | E-01 | Phase 2 |
| E-03 | Game UI | 4 | E-02 | Phase 3 |
| E-04 | Tests | 2 | E-03 | Phase 4 |

```mermaid
flowchart LR
  E01[E-01] --> E02[E-02]
  E02 --> E03[E-03]
  E03 --> E04[E-04]
```

## 4. Execution backlog

### Epic E-01: Foundation & theme

**Goal:** Runnable app shell with design tokens.

| Task ID | Title | Size | Status | Depends on | Owner |
|---------|-------|------|--------|------------|-------|
| T-001 | App theme and color tokens | S | Done | — | |
| T-002 | Main entry + GameScreen scaffold | S | Done | T-001 | |

#### T-001 — App theme and color tokens

| Field | Value |
|-------|-------|
| Layer | Infra |
| Components | `lib/theme/app_theme.dart` |
| PRD refs | FR-018, FR-020 |
| Arch refs | §2, §3 |

**Description:** Define AppTheme with background, primary, secondary, game palette (5 colors), empty cell, radii matching UI_SPEC §2.

**Acceptance criteria:**

- [ ] `AppTheme.light()` returns ThemeData with seed colors from mock
- [ ] `AppTheme.gameColors` exposes 5 puzzle colors

---

#### T-002 — Main entry + GameScreen scaffold

| Field | Value |
|-------|-------|
| Layer | UI |
| Components | `lib/main.dart`, `lib/screens/game_screen.dart` |
| PRD refs | FR-019 |
| Arch refs | §7.1 |

**Description:** Replace counter demo with MaterialApp home GameScreen; header title/subtitle per UI_SPEC.

**Acceptance criteria:**

- [ ] App launches to GameScreen with title and subtitle
- [ ] `flutter analyze` passes

---

### Epic E-02: Domain & game logic

**Goal:** Testable game rules independent of widgets.

| Task ID | Title | Size | Status | Depends on | Owner |
|---------|-------|------|--------|------------|-------|
| T-003 | Cell and GameGrid models | S | Done | T-002 | |
| T-004 | Initial puzzle definition | S | Done | T-003 | |
| T-005 | GameController (paint, undo, hint, restart, win) | M | Done | T-004 | |

#### T-003 — Cell and GameGrid models

| Field | Value |
|-------|-------|
| Layer | Domain |
| Components | `lib/models/cell.dart`, `lib/models/game_grid.dart` |
| PRD refs | §7 |
| Arch refs | §4 |

**Description:** Immutable Cell with copy; GameGrid deep copy for history stack.

**Acceptance criteria:**

- [ ] Cell supports colorIndex and clueNumber
- [ ] GameGrid.copy() produces independent grid for undo

---

#### T-004 — Initial puzzle definition

| Field | Value |
|-------|-------|
| Layer | Domain |
| Components | `lib/domain/puzzle.dart` |
| PRD refs | FR-002 |
| Arch refs | §5.2 |

**Description:** Static 3×3 puzzle with clues 3, 2, 4 at (0,0), (1,1), (2,2).

**Acceptance criteria:**

- [ ] `Puzzle.createInitialGrid()` matches PRD §7 layout

---

#### T-005 — GameController

| Field | Value |
|-------|-------|
| Layer | Domain |
| Components | `lib/domain/game_controller.dart` |
| PRD refs | FR-003–FR-017, R-001–R-004 |
| Arch refs | §6 |

**Description:** ChangeNotifier implementing mock App.tsx behavior.

**Acceptance criteria:**

- [ ] Paint toggles color; undo restores; hint decrements; restart resets hints to 3
- [ ] Win when all cells filled; undo clears win flag
- [ ] canUndo / canHint getters for UI

---

### Epic E-03: Game UI

**Goal:** Full playable screen matching mock.

| Task ID | Title | Size | Status | Depends on | Owner |
|---------|-------|------|--------|------------|-------|
| T-006 | Puzzle grid widget | M | Done | T-005 | |
| T-007 | Color palette widget | S | Done | T-005 | |
| T-008 | Controls + win banner widgets | S | Done | T-005 | |
| T-009 | Wire GameScreen with ListenableBuilder | S | Done | T-006, T-007, T-008 | |

#### T-006 — Puzzle grid widget

| Field | Value |
|-------|-------|
| Layer | UI |
| Components | `lib/widgets/puzzle_grid.dart` |
| PRD refs | FR-001–FR-006 |
| Arch refs | §7, UI_SPEC §5.1 |

**Acceptance criteria:**

- [ ] 3×3 grid in card with gap, borders, clue typography
- [ ] Cell tap calls controller.paintCell

---

#### T-007 — Color palette widget

| Field | Value |
|-------|-------|
| Layer | UI |
| Components | `lib/widgets/color_palette.dart` |
| PRD refs | FR-007–FR-009 |
| Arch refs | UI_SPEC §5.1 |

**Acceptance criteria:**

- [ ] Five 48dp circular swatches with selected border state

---

#### T-008 — Controls + win banner

| Field | Value |
|-------|-------|
| Layer | UI |
| Components | `lib/widgets/game_controls.dart`, `lib/widgets/win_banner.dart` |
| PRD refs | FR-010–FR-017 |
| Arch refs | UI_SPEC §5.1 |

**Acceptance criteria:**

- [ ] Undo/Hint/Restart with disabled states and icons
- [ ] Win banner shows/hides per showWin

---

#### T-009 — Wire GameScreen

| Field | Value |
|-------|-------|
| Layer | UI |
| Components | `lib/screens/game_screen.dart` |
| PRD refs | FR-018–FR-019 |
| Arch refs | §7.1 |

**Acceptance criteria:**

- [ ] Full vertical layout per UI_SPEC
- [ ] ListenableBuilder rebuilds on controller changes

---

### Epic E-04: Tests

**Goal:** Verify core rules and smoke UI.

| Task ID | Title | Size | Status | Depends on | Owner |
|---------|-------|------|--------|------------|-------|
| T-010 | GameController unit tests | S | Done | T-005 | |
| T-011 | Game screen widget smoke test | S | Done | T-009 | |

#### T-010 — GameController unit tests

| Field | Value |
|-------|-------|
| Layer | Test |
| Components | `test/game_controller_test.dart` |
| PRD refs | FR-003, FR-010, FR-014, FR-015 |
| Arch refs | §9 |

**Acceptance criteria:**

- [ ] Tests cover paint, undo, restart, win detection

---

#### T-011 — Widget smoke test

| Field | Value |
|-------|-------|
| Layer | Test |
| Components | `test/game_screen_test.dart` |
| PRD refs | FR-018 |
| Arch refs | §9 |

**Acceptance criteria:**

- [ ] Finds title “Color the Blocks” and grid cells

---

## 5. Critical path

| Order | Task ID | Title |
|-------|---------|-------|
| 1 | T-001 | App theme |
| 2 | T-002 | Main + scaffold |
| 3 | T-003 | Models |
| 4 | T-004 | Puzzle |
| 5 | T-005 | GameController |
| 6 | T-006–T-009 | UI widgets + screen |
| 7 | T-010–T-011 | Tests |

## 6. Testing checklist (V1)

| Area | Minimum verification |
|------|---------------------|
| Domain logic | game_controller_test.dart |
| UI smoke | game_screen_test.dart |
| Analyze | flutter analyze zero errors |

## 7. Out of scope (this plan)

- Multi-puzzle / level select
- Persistent save
- Dark theme
- Strict group-size validation
- Firebase / backend

## 8. Traceability

| Task ID | PRD | Architecture |
|---------|-----|--------------|
| T-005 | FR-003–FR-017 | §6 |
| T-006 | FR-001–FR-006 | §7 |
| T-007 | FR-007–FR-009 | §7 |
| T-008 | FR-010–FR-017 | §7 |

## 9. Progress summary

| Epic | Total | Done | % |
|------|-------|------|---|
| E-01 | 2 | 2 | 100% |
| E-02 | 3 | 3 | 100% |
| E-03 | 4 | 4 | 100% |
| E-04 | 2 | 2 | 100% |

**Overall:** 11 / 11 tasks complete
