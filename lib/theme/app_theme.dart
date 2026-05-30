import 'package:flutter/material.dart';

class AppTheme {
  AppTheme._();

  static const Color background = Color(0xFFF9F8FC);
  static const Color foreground = Color(0xFF2E2A33);
  static const Color card = Color(0xFFFFFFFF);
  static const Color mutedForeground = Color(0xFF7A7385);
  static const Color primary = Color(0xFF6B4FD8);
  static const Color primaryForeground = Color(0xFFFFFFFF);
  static const Color secondary = Color(0xFFF2F0F7);
  static const Color secondaryForeground = Color(0xFF2E2A33);
  static const Color border = Color(0xFFE0DCE8);
  static const Color emptyCell = Color(0xFFF4F2F8);

  static const List<Color> gameColors = [
    Color(0xFFE85D4C),
    Color(0xFF3CB878),
    Color(0xFF4BA3E3),
    Color(0xFF8B5CF6),
    Color(0xFFD946EF),
  ];

  static ThemeData light() {
    const colorScheme = ColorScheme(
      brightness: Brightness.light,
      primary: primary,
      onPrimary: primaryForeground,
      secondary: secondary,
      onSecondary: secondaryForeground,
      surface: card,
      onSurface: foreground,
      error: Color(0xFFE85D4C),
      onError: primaryForeground,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: background,
      textTheme: const TextTheme(
        headlineMedium: TextStyle(
          fontSize: 30,
          fontWeight: FontWeight.bold,
          color: foreground,
        ),
        bodyMedium: TextStyle(
          fontSize: 16,
          color: mutedForeground,
        ),
      ),
    );
  }
}
