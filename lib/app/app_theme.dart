import 'package:flutter/material.dart';

ThemeData buildAppTheme() {
  const seedColor = Color(0xFFE90058);
  const surface = Color(0xFFF7F7FB);
  const textPrimary = Color(0xFF18213A);
  const textMuted = Color(0xFF5D6474);

  final scheme = ColorScheme.fromSeed(
    seedColor: seedColor,
    brightness: Brightness.light,
    surface: surface,
  );

  return ThemeData(
    useMaterial3: true,
    fontFamily: 'SF Pro Text',
    colorScheme: scheme.copyWith(
      primary: seedColor,
      secondary: const Color(0xFF5F16C5),
      surface: surface,
    ),
    scaffoldBackgroundColor: surface,
    textTheme: const TextTheme(
      displaySmall: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.w900,
        color: textPrimary,
        letterSpacing: -0.8,
      ),
      headlineMedium: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.w900,
        color: textPrimary,
        letterSpacing: -0.6,
      ),
      headlineSmall: TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w800,
        color: textPrimary,
      ),
      titleLarge: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w800,
        color: textPrimary,
      ),
      titleMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w700,
        color: textPrimary,
      ),
      bodyLarge: TextStyle(
        fontSize: 16,
        height: 1.45,
        color: textMuted,
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        height: 1.45,
        color: textMuted,
      ),
      bodySmall: TextStyle(
        fontSize: 12,
        height: 1.35,
        color: textMuted,
      ),
      labelLarge: TextStyle(
        fontSize: 13,
        height: 1.2,
        color: textPrimary,
      ),
      labelMedium: TextStyle(
        fontSize: 12,
        height: 1.2,
        color: textPrimary,
      ),
    ),
    cardTheme: CardThemeData(
      color: Colors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(28),
        side: BorderSide(color: Colors.black.withValues(alpha: 0.04)),
      ),
      margin: EdgeInsets.zero,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      centerTitle: false,
      foregroundColor: textPrimary,
    ),
  );
}
