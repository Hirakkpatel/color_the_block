import 'package:flutter/material.dart';

import '../domain/game_controller.dart';
import '../models/cell.dart';
import '../theme/app_theme.dart';

class PuzzleGrid extends StatelessWidget {
  const PuzzleGrid({
    super.key,
    required this.controller,
  });

  final GameController controller;

  @override
  Widget build(BuildContext context) {
    final grid = controller.grid;

    return AspectRatio(
      aspectRatio: 1,
      child: Container(
        decoration: BoxDecoration(
          color: AppTheme.card,
          borderRadius: BorderRadius.circular(16),
          boxShadow: const [
            BoxShadow(
              color: Color(0x1A000000),
              blurRadius: 16,
              offset: Offset(0, 8),
            ),
          ],
        ),
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: GameController.gridSize,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
          ),
          itemCount: GameController.gridSize * GameController.gridSize,
          itemBuilder: (context, index) {
            final row = index ~/ GameController.gridSize;
            final col = index % GameController.gridSize;
            return _GridCell(
              cell: grid.rows[row][col],
              onTap: () => controller.paintCell(row, col),
            );
          },
        ),
      ),
    );
  }
}

class _GridCell extends StatelessWidget {
  const _GridCell({
    required this.cell,
    required this.onTap,
  });

  final Cell cell;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final backgroundColor = cell.colorIndex == null
        ? AppTheme.emptyCell
        : AppTheme.gameColors[cell.colorIndex!];
    final hasFill = cell.colorIndex != null;

    return Material(
      color: backgroundColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: AppTheme.border, width: 2),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Center(
          child: cell.clueNumber == null
              ? null
              : Text(
                  '${cell.clueNumber}',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'monospace',
                    color: hasFill
                        ? Colors.white.withValues(alpha: 0.9)
                        : AppTheme.foreground,
                    shadows: hasFill
                        ? const [
                            Shadow(
                              color: Color(0x33000000),
                              offset: Offset(0, 2),
                              blurRadius: 4,
                            ),
                          ]
                        : null,
                  ),
                ),
        ),
      ),
    );
  }
}
