import 'package:flutter/foundation.dart';

import '../models/cell.dart';
import '../models/game_grid.dart';
import 'puzzle.dart';

class GameController extends ChangeNotifier {
  GameController() {
    _resetSession();
  }

  static const int initialHints = 3;
  static const int gridSize = 3;

  late GameGrid _grid;
  int _selectedColorIndex = 0;
  final List<GameGrid> _history = [];
  int _hintsRemaining = initialHints;
  bool _showWin = false;

  GameGrid get grid => _grid;
  int get selectedColorIndex => _selectedColorIndex;
  int get hintsRemaining => _hintsRemaining;
  bool get showWin => _showWin;
  bool get canUndo => _history.isNotEmpty;
  bool get canHint => _hintsRemaining > 0;

  void selectColor(int index) {
    if (index < 0 || index >= 5) {
      return;
    }
    _selectedColorIndex = index;
    notifyListeners();
  }

  void paintCell(int row, int col) {
    _saveToHistory();
    final cell = _grid.rows[row][col];
    final nextColor =
        cell.colorIndex == _selectedColorIndex ? null : _selectedColorIndex;
    _updateCell(
      row,
      col,
      Cell(colorIndex: nextColor, clueNumber: cell.clueNumber),
    );
    _checkWin();
    notifyListeners();
  }

  void undo() {
    if (_history.isEmpty) {
      return;
    }
    _grid = _history.removeLast();
    _showWin = false;
    notifyListeners();
  }

  void useHint() {
    if (_hintsRemaining <= 0) {
      return;
    }

    _saveToHistory();
    final workingGrid = _grid.copy();
    final rows = workingGrid.rows;

    for (var row = 0; row < gridSize; row++) {
      for (var col = 0; col < gridSize; col++) {
        if (rows[row][col].clueNumber == null) {
          continue;
        }

        for (final position in _adjacentPositions(row, col)) {
          final adjacentRow = position.$1;
          final adjacentCol = position.$2;
          if (rows[adjacentRow][adjacentCol].colorIndex == null) {
            rows[adjacentRow][adjacentCol] = rows[adjacentRow][adjacentCol]
                .copyWith(colorIndex: _selectedColorIndex);
            _grid = workingGrid;
            _hintsRemaining--;
            _checkWin();
            notifyListeners();
            return;
          }
        }
      }
    }
  }

  void restart() {
    _resetSession();
    notifyListeners();
  }

  void _resetSession() {
    _grid = Puzzle.createInitialGrid();
    _selectedColorIndex = 0;
    _history.clear();
    _hintsRemaining = initialHints;
    _showWin = false;
  }

  void _saveToHistory() {
    _history.add(_grid.copy());
  }

  void _updateCell(int row, int col, Cell cell) {
    final rows = _grid.rows.map((r) => List<Cell>.from(r)).toList();
    rows[row][col] = cell;
    _grid = GameGrid(rows);
  }

  void _checkWin() {
    _showWin = _grid.allCellsFilled;
  }

  Iterable<(int, int)> _adjacentPositions(int row, int col) sync* {
    const offsets = [
      (-1, 0),
      (1, 0),
      (0, -1),
      (0, 1),
    ];

    for (final offset in offsets) {
      final nextRow = row + offset.$1;
      final nextCol = col + offset.$2;
      if (nextRow >= 0 &&
          nextRow < gridSize &&
          nextCol >= 0 &&
          nextCol < gridSize) {
        yield (nextRow, nextCol);
      }
    }
  }
}
