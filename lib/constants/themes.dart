import 'package:flutter/material.dart';

// THEMES
final darkTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.dark,
  colorScheme: ColorScheme.dark(
    surface: const Color(0xFF0D0D0D), // Deep black background
    primary: const Color(0xFFBB86FC), // Soft neon purple
    onPrimary: Colors.black,
    secondary: const Color(0xFF7B1FA2), // Rich violet
    onSecondary: Colors.white,
    error: const Color(0xFFCF6679),
    outline: const Color(0xFF333333), // Subtle borders
  ),
  scaffoldBackgroundColor: const Color(0xFF0D0D0D),
);

final lightTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.light,
  colorScheme: ColorScheme.light(
    surface: Colors.white,
    primary: const Color(0xFF6200EE), // Strong brand purple
    onPrimary: Colors.white,
    secondary: const Color(0xFF9C27B0), // Bright magenta-purple
    onSecondary: Colors.white,
    surfaceContainerHighest: const Color(
      0xFFF3E5F5,
    ), // Very light purple tint for cards
    outline: const Color(0xFFE0E0E0),
  ),
  scaffoldBackgroundColor: Colors.white,
);
