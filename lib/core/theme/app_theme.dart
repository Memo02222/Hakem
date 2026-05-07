import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Light Theme Colors
  static const Color _lightBg = Color(0xFFFDF8EE);
  static const Color _lightPrimary = Color(0xFF5C3A21);
  static const Color _lightSecondary = Color(0xFF8B5A2B);
  static const Color _lightAccent = Color(0xFFD2B48C);
  static const Color _lightSurface = Colors.white;

  // Dark Theme Colors
  static const Color _darkBg = Color(0xFF1A120B);
  static const Color _darkPrimary = Color(0xFFE5C07B);
  static const Color _darkSecondary = Color(0xFFD19A3E);
  static const Color _darkAccent = Color(0xFF8B5A2B);
  static const Color _darkSurface = Color(0xFF2C1E16);

  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: const ColorScheme.light(
        primary: _lightPrimary,
        secondary: _lightSecondary,
        surface: _lightSurface,
        onPrimary: _lightBg,
        onSurface: _lightPrimary,
        tertiary: _lightAccent,
      ),
      scaffoldBackgroundColor: _lightBg,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: _lightPrimary),
      ),
      textTheme: GoogleFonts.cairoTextTheme().apply(
        bodyColor: const Color(0xFF3E2723),
        displayColor: _lightPrimary,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: _lightPrimary,
          foregroundColor: _lightBg,
          elevation: 4,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: _lightSurface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        hintStyle: GoogleFonts.cairo(color: Colors.grey.shade500),
      ),
    );
  }

  static ThemeData get dark {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: const ColorScheme.dark(
        primary: _darkPrimary,
        secondary: _darkSecondary,
        surface: _darkSurface,
        onPrimary: _darkBg,
        onSurface: _lightBg,
        tertiary: _darkAccent,
      ),
      scaffoldBackgroundColor: _darkBg,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: _darkPrimary),
      ),
      textTheme: GoogleFonts.cairoTextTheme(ThemeData.dark().textTheme).apply(
        bodyColor: const Color(0xFFE0D4C3),
        displayColor: _darkPrimary,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: _darkPrimary,
          foregroundColor: _darkBg,
          elevation: 4,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: _darkSurface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        hintStyle: GoogleFonts.cairo(color: Colors.grey.shade600),
      ),
    );
  }

  // Common Gradients
  static LinearGradient lightGradient = const LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF5C3A21), Color(0xFF8B5A2B), Color(0xFFF4E4BC)],
    stops: [0.0, 0.3, 1.0],
  );

  static LinearGradient darkGradient = const LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF110B07), Color(0xFF1A120B), Color(0xFF2C1E16)],
    stops: [0.0, 0.5, 1.0],
  );
}
