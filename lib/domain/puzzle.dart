import '../models/cell.dart';
import '../models/game_grid.dart';

class Puzzle {
  Puzzle._();

  static GameGrid createInitialGrid() {
    return GameGrid([
      [
        const Cell(clueNumber: 3),
        const Cell(),
        const Cell(),
      ],
      [
        const Cell(),
        const Cell(clueNumber: 2),
        const Cell(),
      ],
      [
        const Cell(),
        const Cell(),
        const Cell(clueNumber: 4),
      ],
    ]);
  }
}
