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
    return Row(
      children: [
        Expanded(
          child: _ControlButton(
            label: 'Undo',
            icon: Icons.undo,
            onPressed: controller.canUndo ? controller.undo : null,
            backgroundColor: AppTheme.secondary,
            foregroundColor: AppTheme.secondaryForeground,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _ControlButton(
            label: 'Hint (${controller.hintsRemaining})',
            icon: Icons.lightbulb_outline,
            onPressed: controller.canHint ? controller.useHint : null,
            backgroundColor: AppTheme.primary,
            foregroundColor: AppTheme.primaryForeground,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _ControlButton(
            label: 'Restart',
            icon: Icons.refresh,
            onPressed: controller.restart,
            backgroundColor: AppTheme.secondary,
            foregroundColor: AppTheme.secondaryForeground,
          ),
        ),
      ],
    );
  }
}

class _ControlButton extends StatelessWidget {
  const _ControlButton({
    required this.label,
    required this.icon,
    required this.onPressed,
    required this.backgroundColor,
    required this.foregroundColor,
  });

  final String label;
  final IconData icon;
  final VoidCallback? onPressed;
  final Color backgroundColor;
  final Color foregroundColor;

  @override
  Widget build(BuildContext context) {
    final enabled = onPressed != null;

    return Opacity(
      opacity: enabled ? 1 : 0.4,
      child: Material(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, size: 20, color: foregroundColor),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    label,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: foregroundColor,
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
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
