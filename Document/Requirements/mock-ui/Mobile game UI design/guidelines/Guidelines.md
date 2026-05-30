# Color the Blocks — Design Guidelines

## Aesthetic Stance

**Minimalist puzzle aesthetic** — Clean, focused interface that lets the colorful puzzle grid be the hero element. Playful but refined, with generous whitespace and clear interactive affordances.

## Typography

- **Body & UI**: System font stack (inherits from browser defaults)
- **Numbers in grid**: Monospace font for clear, structured display of puzzle clues
- **Headings**: Medium weight (500) for subtle hierarchy without aggressive boldness

## Color Palette

**Background & Surfaces**
- Page background: Soft purple-tinted white `oklch(0.98 0.01 280)`
- Card surfaces: Pure white with subtle shadows
- Empty cells: Very light purple `oklch(0.96 0.01 280)`

**Game Colors** (vibrant, saturated hues for puzzle blocks)
- Color 1: Coral red `oklch(0.65 0.24 25)`
- Color 2: Emerald green `oklch(0.65 0.24 140)`
- Color 3: Sky blue `oklch(0.65 0.24 210)`
- Color 4: Purple `oklch(0.65 0.24 280)`
- Color 5: Magenta `oklch(0.65 0.24 330)`

**Interactive Elements**
- Primary: Purple `oklch(0.55 0.22 280)` — for hint button
- Secondary: Light purple `oklch(0.95 0.01 280)` — for undo/restart buttons
- Foreground: Dark purple-gray `oklch(0.2 0.02 280)`

## Layout & Spacing

- Maximum width: 28rem (448px) for optimal mobile viewing
- Grid: 3×3 cells with 0.5rem gap, contained in rounded card with 1rem padding
- Generous vertical spacing (2rem) between game sections
- Horizontal padding: 1.5rem on mobile to prevent edge-hugging

## Interactive Patterns

**Grid Cells**
- Rounded corners (0.75rem) for friendly, approachable feel
- Scale transforms on hover (1.05×) and active (0.95×) for tactile feedback
- Smooth 200ms transitions for all state changes
- Border: 2px solid on empty cells to clearly define clickable area

**Color Palette Selector**
- Circular swatches (48×48px) for clear color preview
- Active state: thick border (4px) + subtle shadow
- Scale hover effect (1.1×) for discoverability

**Buttons**
- Rounded (0.75rem) to match grid aesthetic
- Icons paired with labels for clarity
- Disabled states: 40% opacity to signal unavailability
- Consistent hover feedback across all controls

## Micro-Interactions

- Numbers in colored cells receive white text with subtle shadow for readability
- Win message animates in from bottom with fade
- All scale transforms use 200ms duration for snappy but smooth feel
- Selected color gets emphasized border and shadow elevation

## Game Mechanics

- **Undo**: Reverses last move, disabled when no history exists
- **Hint**: Colors one strategic cell, shows remaining hints (starts with 3)
- **Restart**: Clears entire board and resets hints to 3
- **Win Condition**: All cells filled (currently simplified — full validation would check numbered group sizes)

## Responsive Considerations

- Fixed aspect ratio grid prevents layout shift during interaction
- Max-width container ensures comfortable viewing on tablets
- Touch-friendly targets (minimum 48×48px for color swatches and grid cells)
