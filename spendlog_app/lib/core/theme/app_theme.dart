import 'package:flutter/material.dart';

/// Centralized application theme configuration.
abstract final class AppTheme {
  /// Primary brand color.
  static const Color primaryIndigo = Color(0xFF3F51B5);

  /// Accent brand color.
  static const Color accentTeal = Color(0xFF009688);

  /// Main scaffold background color.
  static const Color backgroundLight = Color(0xFFF8F9FA);

  /// Error color.
  static const Color errorRed = Color(0xFFD32F2F);

  /// Main light theme configuration.
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primaryIndigo,
        primary: primaryIndigo,
        secondary: accentTeal,
        error: errorRed,
        surface: Colors.white,
      ),
      fontFamily: 'Segoe UI',
      scaffoldBackgroundColor: backgroundLight,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryIndigo,
          foregroundColor: Colors.white,
          minimumSize: const Size(double.infinity, 48),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
    );
  }
}
