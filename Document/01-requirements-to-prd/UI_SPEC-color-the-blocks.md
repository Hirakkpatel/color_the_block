# Color the Blocks — UI Specification

| Field | Value |
|-------|-------|
| Version | 1.0 |
| Status | Draft |
| Last updated | 2026-05-30 |
| Source requirement | Document/Requirements/mock-ui/ (user-specified) |
| Mock UI reference | Document/Requirements/mock-ui/Mobile game UI design/ |

---

## 1. Purpose

This spec translates the React/Figma mock into Flutter Material 3 targets for the single game screen (PRD §8). One screen (SCR-001) contains the full V1 experience.

## 2. Design tokens

| Token | Value | Flutter notes |
|-------|-------|---------------|
| Background | `oklch(0.98 0.01 280)` | Page scaffold background |
| Foreground | `oklch(0.2 0.02 280)` | Title, body text |
| Card | `#ffffff` | Grid container |
| Muted foreground | `oklch(0.5 0.02 280)` | Subtitle |
| Primary | `oklch(0.55 0.22 280)` | Hint button, win banner |
| Primary foreground | white | Hint label, win text |
| Secondary | `oklch(0.95 0.01 280)` | Undo / Restart buttons |
| Border | `oklch(0.88 0.01 280)` | Cell borders |
| Empty cell | `oklch(0.96 0.01 280)` | Unfilled grid cells |
| Radius (base) | 12px (`0.75rem`) | Cells, buttons, card |
| Radius (card) | 16px (`rounded-2xl`) | Grid card |
| Game color 1 | `oklch(0.65 0.24 25)` | Coral red |
| Game color 2 | `oklch(0.65 0.24 140)` | Emerald |
| Game color 3 | `oklch(0.65 0.24 210)` | Sky blue |
| Game color 4 | `oklch(0.65 0.24 280)` | Purple |
| Game color 5 | `oklch(0.65 0.24 330)` | Magenta |
| Typography — title | 30sp, bold | “Color the Blocks” |
| Typography — subtitle | 16sp, muted | “Match the numbered groups” |
| Typography — clue | 28sp, monospace, bold | Grid numbers |

## 3. Navigation model

Single route: **GameScreen** at app launch. No tabs, drawer, or secondary routes in V1.

## 4. Screen inventory

| Screen ID | Name | PRD §8 ref | Mock reference |
|-----------|------|------------|----------------|
| SCR-001 | Game screen | §8.1 | `src/app/App.tsx` |

## 5. Per-screen specification

### 5.1 Game screen (SCR-001)

**Purpose:** Play one puzzle with full controls.

**Layout (top → bottom, centered, max width ~448dp):**

1. **Header** — centered title + subtitle; 8dp gap between
2. **Grid card** — white card, shadow, 16dp padding, square aspect; 3×3 grid with 8dp gap
3. **Palette** — row of 5 circular swatches, 12dp gap, centered
4. **Controls** — row of 3 equal-width buttons (Undo | Hint (n) | Restart), 12dp gap
5. **Win banner** — primary-colored rounded card, centered copy; visible when won

**Copy:**

- Title: `Color the Blocks`
- Subtitle: `Match the numbered groups`
- Undo button: `Undo` + undo icon
- Hint button: `Hint (n)` + lightbulb icon
- Restart button: `Restart` + rotate icon
- Win: `🎉 You Win! 🎉`

**Interactions:**

| Element | Behavior |
|---------|----------|
| Grid cell | Tap → apply selected color or clear if same color; scale feedback on press |
| Color swatch | Tap → set selected; selected gets 4dp foreground border + shadow |
| Undo | Restore previous grid; disabled at 40% opacity when history empty |
| Hint | Fill one hint cell; disabled at 40% opacity when hints = 0 |
| Restart | Reset puzzle, hints, history, win |

**Cell visual:**

- Rounded 12dp, 2dp border
- Filled: palette color background; clue uses white 90% opacity + subtle shadow
- Empty: empty token background; clue uses foreground color

## 6. States and edge cases

| State | Treatment |
|-------|-------------|
| Undo disabled | opacity 0.4, no tap |
| Hint disabled | opacity 0.4, no tap |
| Win | Banner below controls; undo dismisses win state |
| Loading | N/A — instant local render |

## 7. Open questions (UI)

- Dark theme tokens exist in mock CSS but excluded from V1 (PRD §3.3)
- Win animation: mock uses fade/slide — Flutter may use `AnimatedOpacity` / `SlideTransition`

## 8. Traceability

| UI spec section | Source |
|-----------------|--------|
| §2 Tokens | `src/styles/theme.css`, `guidelines/Guidelines.md` |
| §5 Layout | `src/app/App.tsx` |
| §5 Interactions | `src/app/App.tsx`, `Guidelines.md` — Interactive Patterns |
