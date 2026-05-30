import 'package:color_the_block/domain/game_controller.dart';
import 'package:color_the_block/domain/puzzle.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('GameController', () {
    test('initial puzzle matches expected clues', () {
      final grid = Puzzle.createInitialGrid();

      expect(grid.rows[0][0].clueNumber, 3);
      expect(grid.rows[1][1].clueNumber, 2);
      expect(grid.rows[2][2].clueNumber, 4);
      expect(grid.rows[0][1].colorIndex, isNull);
    });

    test('paintCell toggles selected color on and off', () {
      final controller = GameController();

      controller.paintCell(0, 1);
      expect(controller.grid.rows[0][1].colorIndex, 0);

      controller.paintCell(0, 1);
      expect(controller.grid.rows[0][1].colorIndex, isNull);
    });

    test('undo restores previous grid and clears win', () {
      final controller = GameController();

      controller.paintCell(0, 1);
      controller.undo();

      expect(controller.grid.rows[0][1].colorIndex, isNull);
      expect(controller.showWin, isFalse);
      expect(controller.canUndo, isFalse);
    });

    test('restart resets hints and history', () {
      final controller = GameController();

      controller.paintCell(0, 1);
      controller.useHint();
      controller.restart();

      expect(controller.hintsRemaining, GameController.initialHints);
      expect(controller.canUndo, isFalse);
      expect(controller.grid.rows[0][1].colorIndex, isNull);
    });

    test('win triggers when all cells are filled', () {
      final controller = GameController();

      for (var row = 0; row < GameController.gridSize; row++) {
        for (var col = 0; col < GameController.gridSize; col++) {
          controller.paintCell(row, col);
        }
      }

      expect(controller.showWin, isTrue);
    });
  });
}
