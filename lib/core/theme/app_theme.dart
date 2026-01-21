import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: const Color(0xFF020617), // slate-950
      primaryColor: const Color(0xFF06B6D4), // cyan-500
      colorScheme: const ColorScheme.dark(
        primary: Color(0xFF06B6D4), // cyan-400
        secondary: Color(0xFFA855F7), // purple-500
        surface: Color(0xFF0F172A), // slate-900
        background: Color(0xFF020617), // slate-950
        error: Color(0xFFEF4444), // red-500
      ),
      textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme),
      appBarTheme: AppBarTheme(
        backgroundColor: const Color(0xFF020617).withOpacity(0.8),
        foregroundColor: Colors.white,
        elevation: 0,
        titleTextStyle: GoogleFonts.inter(
          fontSize: 24,
          fontWeight: FontWeight.w900,
          color: Colors.white,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFF4F46E5), // indigo-600
          foregroundColor: Colors.white,
          textStyle: GoogleFonts.inter(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      cardTheme: const CardTheme(
        color: Color(0xFF0F172A), // slate-900
        elevation: 0,
      ),
    );
  }
}