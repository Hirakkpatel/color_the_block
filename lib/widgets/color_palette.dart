import 'package:flutter/material.dart';

import '../domain/game_controller.dart';
import '../theme/app_theme.dart';

class ColorPalette extends StatelessWidget {
  const ColorPalette({
    super.key,
    required this.controller,
  });

  final GameController controller;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(AppTheme.gameColors.length, (index) {
        final isSelected = controller.selectedColorIndex == index;
        return Padding(
          padding: EdgeInsets.only(
            right: index == AppTheme.gameColors.length - 1 ? 0 : 12,
          ),
          child: Material(
            color: AppTheme.gameColors[index],
            shape: CircleBorder(
              side: BorderSide(
                color: isSelected ? AppTheme.foreground : Colors.transparent,
                width: 4,
              ),
            ),
            elevation: isSelected ? 4 : 2,
            shadowColor: Colors.black26,
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: () => controller.selectColor(index),
              child: const SizedBox(width: 48, height: 48),
            ),
          ),
        );
      }),
    );
  }
}
