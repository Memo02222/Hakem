import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Brand Colors
  static const Color primaryEmerald = Color(0xFF10B981);
  static const Color deepEmerald = Color(0xFF064E3B);
  static const Color midnightTeal = Color(0xFF022C22);
  static const Color goldAccent = Color(0xFFF59E0B);
  static const Color softGold = Color(0xFFFDE68A);
  static const Color glassWhite = Color(0x1AFFFFFF);
  static const Color surfaceTeal = Color(0xFF065F46);

  static ThemeData get theme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: midnightTeal,
      colorScheme: const ColorScheme.dark(
        primary: primaryEmerald,
        secondary: goldAccent,
        surface: surfaceTeal,
        onPrimary: Colors.white,
        onSurface: Colors.white,
        tertiary: softGold,
      ),
      textTheme: GoogleFonts.cairoTextTheme(ThemeData.dark().textTheme).apply(
        bodyColor: Colors.white.withOpacity(0.9),
        displayColor: softGold,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: softGold),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryEmerald,
          foregroundColor: midnightTeal,
          elevation: 8,
          shadowColor: primaryEmerald.withOpacity(0.4),
          padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 32),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          textStyle: GoogleFonts.cairo(fontWeight: FontWeight.bold, fontSize: 18),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: glassWhite,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
          borderSide: BorderSide(color: primaryEmerald.withOpacity(0.3)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
          borderSide: BorderSide(color: primaryEmerald.withOpacity(0.1)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
          borderSide: const BorderSide(color: primaryEmerald, width: 2),
        ),
        hintStyle: GoogleFonts.cairo(color: Colors.white.withOpacity(0.4)),
        prefixIconColor: primaryEmerald,
      ),
      cardTheme: CardThemeData(
        color: glassWhite,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(28),
          side: BorderSide(color: Colors.white.withOpacity(0.1)),
        ),
      ),
    );
  }

  // Modern Gradients
  static const LinearGradient mainGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [midnightTeal, deepEmerald, midnightTeal],
  );

  static const LinearGradient glassGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Colors.white12,
      Colors.white10,
    ],
  );
}
