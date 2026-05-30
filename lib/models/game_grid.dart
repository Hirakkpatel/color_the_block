import 'cell.dart';

class GameGrid {
  const GameGrid(this.rows);

  final List<List<Cell>> rows;

  int get size => rows.length;

  GameGrid copy() {
    return GameGrid(
      rows
          .map(
            (row) => row
                .map(
                  (cell) => Cell(
                    colorIndex: cell.colorIndex,
                    clueNumber: cell.clueNumber,
                  ),
                )
                .toList(),
          )
          .toList(),
    );
  }

  bool get allCellsFilled {
    return rows.every(
      (row) => row.every((cell) => cell.colorIndex != null),
    );
  }
}
