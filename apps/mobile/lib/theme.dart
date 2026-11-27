import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class JaiTheme {
  static const blue900 = Color(0xFF0B3D91);
  static const blue700 = Color(0xFF1A56C4);
  static const blue50 = Color(0xFFEFF4FF);
  static const ink = Color(0xFF0F172A);
  static const muted = Color(0xFF64748B);
  static const surface = Color(0xFFF4F7FB);
  static const green600 = Color(0xFF15803D);
  static const orange500 = Color(0xFFF59E0B);
  static const orange700 = Color(0xFFC2410C);
  static const warnBg = Color(0xFFFFFBEB);
  static const line = Color(0xFFE2E8F0);

  static ThemeData light() {
    final text = GoogleFonts.dmSansTextTheme().apply(
      bodyColor: ink,
      displayColor: ink,
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: blue900,
        primary: blue900,
        surface: surface,
      ),
      scaffoldBackgroundColor: surface,
      textTheme: text,
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.white,
        foregroundColor: ink,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: GoogleFonts.dmSans(
          fontWeight: FontWeight.w700,
          fontSize: 18,
          color: ink,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: blue900,
          foregroundColor: Colors.white,
          minimumSize: const Size.fromHeight(52),
          textStyle: GoogleFonts.dmSans(
            fontWeight: FontWeight.w700,
            fontSize: 16,
          ),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        hintStyle: GoogleFonts.dmSans(color: muted),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: line),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: line),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: blue700, width: 1.5),
        ),
      ),
    );
  }
}
