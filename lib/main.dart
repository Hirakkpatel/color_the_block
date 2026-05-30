import 'package:flutter/material.dart';

import 'screens/game_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const ColorTheBlockApp());
}

class ColorTheBlockApp extends StatelessWidget {
  const ColorTheBlockApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Color the Blocks',
      theme: AppTheme.light(),
      home: const GameScreen(),
    );
  }
}
