import 'package:flutter/material.dart';

class AppTheme {
  // Core palette
  static const Color bgDark    = Color(0xFF0D0B1E);
  static const Color bgCard    = Color(0xFF16132A);
  static const Color bgCardAlt = Color(0xFF1E1A35);
  static const Color purple    = Color(0xFF7C3AED);
  static const Color purpleLight = Color(0xFFAB6FF5);
  static const Color purpleDim = Color(0xFF4C2A8A);
  static const Color pink      = Color(0xFFEC4899);
  static const Color cyan      = Color(0xFF22D3EE);
  static const Color textPrimary   = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFB0A8D0);

  static final LinearGradient purpleGradient = LinearGradient(
    colors: [purple, purpleLight],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static final LinearGradient bgGradient = LinearGradient(
    colors: [bgDark, Color(0xFF150F2D)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static ThemeData get darkTheme => ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: bgDark,
    fontFamily: 'Poppins',
    colorScheme: const ColorScheme.dark(
      primary: purple,
      secondary: purpleLight,
      surface: bgCard,
    ),
    textTheme: const TextTheme(
      headlineLarge: TextStyle(color: textPrimary, fontWeight: FontWeight.w700, fontSize: 28),
      headlineMedium: TextStyle(color: textPrimary, fontWeight: FontWeight.w700, fontSize: 22),
      titleLarge: TextStyle(color: textPrimary, fontWeight: FontWeight.w600, fontSize: 18),
      titleMedium: TextStyle(color: textPrimary, fontWeight: FontWeight.w600, fontSize: 15),
      bodyLarge: TextStyle(color: textSecondary, fontSize: 14),
      bodyMedium: TextStyle(color: textSecondary, fontSize: 13),
      labelLarge: TextStyle(color: textPrimary, fontWeight: FontWeight.w600, fontSize: 14),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: purple,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      ),
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      titleTextStyle: TextStyle(
        color: textPrimary,
        fontWeight: FontWeight.w700,
        fontSize: 22,
        letterSpacing: 0.5,
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: bgCardAlt,
      hintStyle: const TextStyle(color: Colors.white30),
      prefixIconColor: Colors.white38,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: purple, width: 1.5),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
    ),
  );
}