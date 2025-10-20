import 'package:flutter/material.dart';

/// The `AppTheme` class in Dart defines a method to retrieve a theme with Material3 design and a custom
/// color scheme with high contrast colors.
class AppTheme {
  ThemeData getTheme() => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF1E88E5), // Bright blue
      brightness: Brightness.light,
    ).copyWith(
      primary: const Color(0xFF1565C0), // Deep blue
      secondary: const Color(0xFFFF6F00), // Vibrant orange
      tertiary: const Color(0xFF00897B), // Teal
      surface: Colors.white,
      onPrimary: Colors.white,
      onSecondary: Colors.white,
      onSurface: const Color(0xFF212121),
    ),
    scaffoldBackgroundColor: const Color(0xFF0D47A1), // Dark blue background
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF1565C0),
      foregroundColor: Colors.white,
      elevation: 0,
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: Color(0xFFFF6F00), // Orange buttons
      foregroundColor: Colors.white,
      elevation: 6,
    ),
    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.bold,
        fontSize: 48,
      ),
      titleMedium: TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.w600,
      ),
      bodyMedium: TextStyle(
        color: Colors.white,
      ),
    ),
  );
}
