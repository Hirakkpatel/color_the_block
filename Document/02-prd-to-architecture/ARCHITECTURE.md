# Color the Blocks — Implementation Architecture

| Field | Value |
|-------|-------|
| Version | 1.0 |
| Status | Draft |
| Last updated | 2026-05-30 |
| Source PRD(s) | Document/01-requirements-to-prd/PRD-color-the-blocks.md v1.0 |
| Platform | Flutter |

---

## 1. Architecture overview

V1 uses a **single-screen, local-state** architecture: presentation widgets observe a domain **GameController** that owns grid state, history, hints, and win detection. No backend, persistence, or navigation stack. This matches the mock’s React `useState` pattern while separating pure game logic from Flutter UI for testability.

### 1.1 Architectural principles

| Principle | Rationale (from PRD) |
|-----------|----------------------|
| Single screen, no router | FR-019 — one page game |
| Local in-memory state | R-005, §3.3 non-goals exclude persistence |
| Domain logic testable without widgets | Undo, hint, win rules (FR-010–FR-017) |
| UI fidelity to mock tokens | FR-018–FR-020, UI_SPEC §2 |
| Keep V1 win check simple | R-004 — all cells filled |

### 1.2 High-level diagram

```mermaid
flowchart TB
  subgraph presentation [Presentation]
    GS[GameScreen]
    GW[Grid / Palette / Controls widgets]
  end
  subgraph domain [Domain]
    GC[GameController]
    PU[Puzzle definitions]
  end
  GS --> GW
  GW --> GC
  GC --> PU
```

## 2. Technology stack

| Layer | Choice | Version / notes |
|-------|--------|-----------------|
| Language | Dart | ^3.12.0 (`pubspec.yaml`) |
| UI | Flutter Material 3 | Light theme from UI_SPEC tokens |
| Structure | `lib/models`, `lib/domain`, `lib/screens`, `lib/widgets`, `lib/theme` | |
| Persistence / backend | None V1 | |
| Async | Synchronous game ops | |
| Navigation | `MaterialApp(home: GameScreen())` | Single route |
| State | `ChangeNotifier` + `ListenableBuilder` | No extra packages V1 |

## 3. Package structure

```
lib/
├── main.dart                 # runApp, MaterialApp
├── theme/
│   └── app_theme.dart        # ColorScheme, text styles, game palette
├── models/
│   ├── cell.dart             # colorIndex, clueNumber
│   └── game_grid.dart        # 3x3 grid helpers, deep copy
├── domain/
│   ├── puzzle.dart           # initial puzzle definition
│   └── game_controller.dart  # paint, undo, hint, restart, win
├── screens/
│   └── game_screen.dart      # SCR-001 layout
└── widgets/
    ├── puzzle_grid.dart
    ├── color_palette.dart
    ├── game_controls.dart
    └── win_banner.dart
```

## 4. Domain model

| Domain type | Key fields | Notes |
|-------------|------------|-------|
| Cell | `int? colorIndex`, `int? clueNumber` | Clue fixed at puzzle init |
| GameGrid | `List<List<Cell>> rows` | 3×3 |
| GameController | grid, selectedColorIndex, history, hintsRemaining, showWin | ChangeNotifier |

### 4.1 Enumerations and taxonomies

| Type | Values | Notes |
|------|--------|-------|
| Palette index | 0–4 | Maps to AppTheme.gameColors |

## 5. Data layer

N/A for V1 — no persistence or remote API.

### 5.1 Schema / collections

None.

### 5.2 Access patterns

| Component | Responsibility |
|-----------|----------------|
| `Puzzle.initialGrid` | Factory for starter puzzle |

### 5.3 Migrations and seed data

N/A.

## 6. Domain / application layer

| Use case / operation | Input | Output | PRD refs |
|----------------------|-------|--------|----------|
| selectColor | index 0–4 | updates selectedColorIndex | FR-009 |
| paintCell | row, col | toggles color or clears; pushes history; checks win | FR-003, FR-004, FR-015 |
| undo | — | pops history; clears win | FR-010, FR-017 |
| useHint | — | fills adjacent empty cell; decrements hints | FR-011, FR-012 |
| restart | — | resets grid, history, hints, win | FR-014 |
| checkWin | grid | showWin if all cells have color | FR-015, R-004 |

## 7. Presentation layer

### 7.1 Screen map (PRD → UI)

| PRD screen | lib path / route | State / VM | Primary operations |
|------------|------------------|------------|-------------------|
| Game (SCR-001) | `lib/screens/game_screen.dart` | `GameController` | paint, undo, hint, restart |

Reference **UI_SPEC-color-the-blocks.md** for tokens and layout.

### 7.2 Navigation graph

```mermaid
flowchart LR
  Launch[App launch] --> GameScreen[GameScreen]
```

### 7.3 UI state patterns

| State | UI |
|-------|-----|
| canUndo false | Undo button disabled styling |
| hintsRemaining 0 | Hint button disabled |
| showWin true | WinBanner visible |

## 8. Cross-cutting concerns

### 8.1 Product rules (implementation)

| Rule ID | Enforcement layer | Mechanism |
|---------|-------------------|-----------|
| R-001 | GameController.useHint | Guard hintsRemaining > 0 |
| R-002 | GameController.restart | Clear history list |
| R-003 | Puzzle.initialGrid | clueNumber set only at init |
| R-004 | GameController._checkWin | all cells colorIndex != null |
| R-005 | Architecture | No network/persistence imports |

## 9. Non-functional requirements

| Concern | Approach |
|---------|----------|
| Touch targets | Min 48dp swatches and grid cells |
| Performance | O(1) grid ops; 3×3 only |
| Testability | Unit tests on GameController + Puzzle |

## 10. V1 implementation phases

| Phase | Scope | PRD modules |
|-------|-------|-------------|
| 1 | Theme, app shell, folder layout | FR-018, FR-019 |
| 2 | Models + GameController + Puzzle | §6.1–6.4, §7 |
| 3 | Game screen + widgets | §8, UI_SPEC §5 |
| 4 | Widget + unit tests | Quality gate |

## 11. Traceability matrix

| PRD ID | Source PRD file | Architecture section | Component(s) |
|--------|-----------------|---------------------|--------------|
| FR-001–FR-006 | PRD-color-the-blocks.md | §6, §7 | PuzzleGrid, GameController |
| FR-007–FR-009 | PRD-color-the-blocks.md | §7 | ColorPalette |
| FR-010–FR-014 | PRD-color-the-blocks.md | §6 | GameController, GameControls |
| FR-015–FR-017 | PRD-color-the-blocks.md | §6, §7 | GameController, WinBanner |
| FR-018–FR-020 | PRD-color-the-blocks.md | §7 | GameScreen, AppTheme |

## 12. Decisions, alternatives, and open questions

### Architecture decisions (ADRs)

| ID | Decision | Alternatives considered |
|----|----------|-------------------------|
| ADR-001 | ChangeNotifier for V1 state | Riverpod/Bloc — rejected for minimal deps on single screen |
| ADR-002 | Approximate OKLCH colors as Flutter Color values | Package oklch — rejected; hand-mapped constants from mock |
| ADR-003 | Simplified win = all filled | Full flood-fill group validator — deferred per PRD §12 |

### Open questions

- Carry forward PRD §12 group-validation and multi-puzzle questions
- Hint algorithm may need puzzle-aware logic in V2
