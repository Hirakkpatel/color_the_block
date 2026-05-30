import { useState, useCallback } from 'react';
import { RotateCcw, Undo, Lightbulb } from 'lucide-react';

type CellState = {
  color: number | null;
  number: number | null;
};

type GameState = CellState[][];
type HistoryEntry = GameState;

const INITIAL_PUZZLE: GameState = [
  [{ color: null, number: 3 }, { color: null, number: null }, { color: null, number: null }],
  [{ color: null, number: null }, { color: null, number: 2 }, { color: null, number: null }],
  [{ color: null, number: null }, { color: null, number: null }, { color: null, number: 4 }],
];

const COLORS = [
  'var(--game-color-1)',
  'var(--game-color-2)',
  'var(--game-color-3)',
  'var(--game-color-4)',
  'var(--game-color-5)',
];

export default function App() {
  const [grid, setGrid] = useState<GameState>(INITIAL_PUZZLE);
  const [selectedColor, setSelectedColor] = useState<number>(0);
  const [history, setHistory] = useState<HistoryEntry[]>([]);
  const [hintsRemaining, setHintsRemaining] = useState(3);
  const [showWin, setShowWin] = useState(false);

  const saveToHistory = useCallback((currentGrid: GameState) => {
    setHistory(prev => [...prev, currentGrid.map(row => row.map(cell => ({ ...cell })))]);
  }, []);

  const handleCellClick = useCallback((row: number, col: number) => {
    saveToHistory(grid);
    const newGrid = grid.map((r, rIdx) =>
      r.map((cell, cIdx) => {
        if (rIdx === row && cIdx === col) {
          return { ...cell, color: cell.color === selectedColor ? null : selectedColor };
        }
        return { ...cell };
      })
    );
    setGrid(newGrid);
    checkWin(newGrid);
  }, [grid, selectedColor, saveToHistory]);

  const handleUndo = useCallback(() => {
    if (history.length > 0) {
      const previousState = history[history.length - 1];
      setGrid(previousState);
      setHistory(prev => prev.slice(0, -1));
      setShowWin(false);
    }
  }, [history]);

  const handleRestart = useCallback(() => {
    setGrid(INITIAL_PUZZLE);
    setHistory([]);
    setHintsRemaining(3);
    setShowWin(false);
  }, []);

  const handleHint = useCallback(() => {
    if (hintsRemaining > 0) {
      saveToHistory(grid);
      // Simple hint: fill one empty cell that's part of a numbered group
      const newGrid = grid.map(row => row.map(cell => ({ ...cell })));

      // Find a numbered cell and color one adjacent empty cell
      for (let r = 0; r < 3; r++) {
        for (let c = 0; c < 3; c++) {
          if (newGrid[r][c].number !== null) {
            const adjacents = [
              [r - 1, c], [r + 1, c], [r, c - 1], [r, c + 1]
            ].filter(([nr, nc]) => nr >= 0 && nr < 3 && nc >= 0 && nc < 3);

            for (const [ar, ac] of adjacents) {
              if (newGrid[ar][ac].color === null) {
                newGrid[ar][ac].color = selectedColor;
                setGrid(newGrid);
                setHintsRemaining(prev => prev - 1);
                checkWin(newGrid);
                return;
              }
            }
          }
        }
      }
    }
  }, [grid, hintsRemaining, selectedColor, saveToHistory]);

  const checkWin = (currentGrid: GameState) => {
    // Simple win check: all cells filled
    const allFilled = currentGrid.every(row => row.every(cell => cell.color !== null));
    if (allFilled) {
      setShowWin(true);
    }
  };

  return (
    <div className="size-full flex items-center justify-center bg-background">
      <div className="w-full max-w-md px-6 py-8 flex flex-col items-center gap-8">
        {/* Header */}
        <div className="text-center">
          <h1 className="text-3xl font-bold text-foreground mb-2">Color the Blocks</h1>
          <p className="text-muted-foreground">Match the numbered groups</p>
        </div>

        {/* Game Grid */}
        <div className="w-full aspect-square max-w-sm bg-card rounded-2xl shadow-lg p-4">
          <div className="grid grid-cols-3 gap-2 h-full">
            {grid.map((row, rowIdx) =>
              row.map((cell, colIdx) => (
                <button
                  key={`${rowIdx}-${colIdx}`}
                  onClick={() => handleCellClick(rowIdx, colIdx)}
                  className="aspect-square rounded-xl border-2 border-border transition-all duration-200 hover:scale-105 active:scale-95 flex items-center justify-center relative overflow-hidden"
                  style={{
                    backgroundColor: cell.color !== null ? COLORS[cell.color] : 'var(--game-empty)',
                  }}
                >
                  {cell.number !== null && (
                    <span
                      className="text-3xl font-mono font-bold"
                      style={{
                        color: cell.color !== null ? 'rgba(255, 255, 255, 0.9)' : 'var(--foreground)',
                        textShadow: cell.color !== null ? '0 2px 4px rgba(0,0,0,0.2)' : 'none'
                      }}
                    >
                      {cell.number}
                    </span>
                  )}
                </button>
              ))
            )}
          </div>
        </div>

        {/* Color Palette */}
        <div className="flex gap-3 items-center justify-center">
          {COLORS.map((color, idx) => (
            <button
              key={idx}
              onClick={() => setSelectedColor(idx)}
              className="w-12 h-12 rounded-full transition-all duration-200 hover:scale-110 active:scale-95 border-4"
              style={{
                backgroundColor: color,
                borderColor: selectedColor === idx ? 'var(--foreground)' : 'transparent',
                boxShadow: selectedColor === idx ? '0 4px 12px rgba(0, 0, 0, 0.15)' : '0 2px 4px rgba(0, 0, 0, 0.1)',
              }}
            />
          ))}
        </div>

        {/* Controls */}
        <div className="flex gap-3 w-full max-w-sm">
          <button
            onClick={handleUndo}
            disabled={history.length === 0}
            className="flex-1 flex items-center justify-center gap-2 px-4 py-3 bg-secondary text-secondary-foreground rounded-xl font-medium transition-all duration-200 hover:bg-accent disabled:opacity-40 disabled:cursor-not-allowed"
          >
            <Undo className="w-5 h-5" />
            Undo
          </button>

          <button
            onClick={handleHint}
            disabled={hintsRemaining === 0}
            className="flex-1 flex items-center justify-center gap-2 px-4 py-3 bg-primary text-primary-foreground rounded-xl font-medium transition-all duration-200 hover:opacity-90 disabled:opacity-40 disabled:cursor-not-allowed"
          >
            <Lightbulb className="w-5 h-5" />
            Hint ({hintsRemaining})
          </button>

          <button
            onClick={handleRestart}
            className="flex-1 flex items-center justify-center gap-2 px-4 py-3 bg-secondary text-secondary-foreground rounded-xl font-medium transition-all duration-200 hover:bg-accent"
          >
            <RotateCcw className="w-5 h-5" />
            Restart
          </button>
        </div>

        {/* Win Message */}
        {showWin && (
          <div className="bg-primary text-primary-foreground px-6 py-4 rounded-2xl shadow-lg animate-in fade-in slide-in-from-bottom-4 duration-500">
            <p className="text-lg font-bold text-center">🎉 You Win! 🎉</p>
          </div>
        )}
      </div>
    </div>
  );
}
