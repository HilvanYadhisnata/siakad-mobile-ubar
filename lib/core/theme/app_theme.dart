import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const primary = Color(0xFF1F5FAE); // biru utama UBAR
  static const secondary = Color(0xFF7AB648); // hijau utama UBAR

  static ThemeData get light {
    final scheme = ColorScheme.fromSeed(seedColor: primary, secondary: secondary);
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      textTheme: GoogleFonts.poppinsTextTheme(),
      inputDecorationTheme: const InputDecorationTheme(border: OutlineInputBorder()),
      cardTheme: CardThemeData(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
    );
  }
}
