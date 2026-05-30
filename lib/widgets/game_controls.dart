import 'package:flutter/material.dart';

import '../domain/game_controller.dart';
import '../theme/app_theme.dart';

class GameControls extends StatelessWidget {
  const GameControls({
    super.key,
    required this.controller,
  });

  final GameController controller;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: Material(
        color: AppTheme.secondary,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          onTap: controller.restart,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(
                  Icons.refresh,
                  size: 20,
                  color: AppTheme.secondaryForeground,
                ),
                SizedBox(width: 8),
                Text(
                  'Restart',
                  style: TextStyle(
                    color: AppTheme.secondaryForeground,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
