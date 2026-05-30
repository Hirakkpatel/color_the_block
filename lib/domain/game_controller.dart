import 'package:flutter/foundation.dart';

import '../models/cell.dart';
import '../models/game_grid.dart';
import 'puzzle.dart';

class GameController extends ChangeNotifier {
  GameController() {
    _resetSession();
  }

  static const int gridSize = 3;

  late GameGrid _grid;
  int _selectedColorIndex = 0;
  bool _showWin = false;

  GameGrid get grid => _grid;
  int get selectedColorIndex => _selectedColorIndex;
  bool get showWin => _showWin;

  void selectColor(int index) {
    if (index < 0 || index >= 5) {
      return;
    }
    _selectedColorIndex = index;
    notifyListeners();
  }

  void paintCell(int row, int col) {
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

  void restart() {
    _resetSession();
    notifyListeners();
  }

  void _resetSession() {
    _grid = Puzzle.createInitialGrid();
    _selectedColorIndex = 0;
    _showWin = false;
  }

  void _updateCell(int row, int col, Cell cell) {
    final rows = _grid.rows.map((r) => List<Cell>.from(r)).toList();
    rows[row][col] = cell;
    _grid = GameGrid(rows);
  }

  void _checkWin() {
    _showWin = _grid.allCellsFilled;
  }
}
