import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Warna dan ukuran dari file Penpot "SIAKAD Mobile" (token set kartu-studi dan palet Gelap).
class AppTheme {
  static const primary = Color(0xFF1F5FAE); // biru utama UBAR
  static const secondary = Color(0xFF7AB648); // hijau utama UBAR (daun logo)
  static const teal = Color(0xFF1D6B75);

  static const radiusField = 8.0;
  static const radiusButton = 12.0;
  static const radiusSheet = 16.0;
  static const radiusKtm = 20.0;

  static const lightScheme = ColorScheme(
    brightness: Brightness.light,
    primary: primary,
    onPrimary: Colors.white,
    primaryContainer: Color(0xFFDCE8FA),
    onPrimaryContainer: Color(0xFF0E2F57),
    secondary: secondary,
    onSecondary: Color(0xFF0E2F57),
    tertiary: teal,
    onTertiary: Colors.white,
    error: Color(0xFFB3261E),
    onError: Colors.white,
    surface: Color(0xFFF6F8FB),
    onSurface: Color(0xFF0E2F57),
    onSurfaceVariant: Color(0xFF4A5B72),
    surfaceContainerLowest: Colors.white,
    surfaceContainer: Colors.white,
    surfaceContainerHigh: Color(0xFFE6EFFB),
    outline: Color(0xFF7C8AA0),
    outlineVariant: Color(0xFFD5DCE6),
  );

  static ThemeData get light => _build(lightScheme, AppStatusColors.light);

  static const darkScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: Color(0xFF8DB8F2), // biru teks: teks dan ikon di latar gelap
    onPrimary: Color(0xFF0F1726),
    primaryContainer: Color(0xFF1E3A62),
    onPrimaryContainer: Color(0xFF8DB8F2),
    secondary: secondary,
    onSecondary: Color(0xFF0F1726),
    tertiary: teal,
    onTertiary: Colors.white,
    error: Color(0xFFFF8A80),
    onError: Color(0xFF0F1726),
    surface: Color(0xFF0F1726),
    onSurface: Color(0xFFE7EEF8),
    onSurfaceVariant: Color(0xFFA9B6C9),
    surfaceContainerLowest: Color(0xFF182235),
    surfaceContainer: Color(0xFF182235),
    surfaceContainerHigh: Color(0xFF16233A),
    outline: Color(0xFF5C6B84),
    outlineVariant: Color(0xFF2A3750),
  );

  static ThemeData get dark => _build(darkScheme, AppStatusColors.dark);

  static ThemeData _build(ColorScheme s, AppStatusColors status) {
    final base = ThemeData(useMaterial3: true, colorScheme: s);
    // Tombol utama tetap biru tua di dua mode, sesuai desain (teks putih kontras 6,5:1).
    final buttonStyle = FilledButton.styleFrom(
      backgroundColor: primary,
      foregroundColor: Colors.white,
      minimumSize: const Size.fromHeight(48),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(radiusButton),
      ),
    );
    return base.copyWith(
      scaffoldBackgroundColor: s.surface,
      textTheme: GoogleFonts.plusJakartaSansTextTheme(base.textTheme),
      extensions: [status],
      appBarTheme: AppBarTheme(
        backgroundColor: s.surfaceContainerHigh,
        foregroundColor: s.onSurface,
        elevation: 0,
      ),
      filledButtonTheme: FilledButtonThemeData(style: buttonStyle),
      elevatedButtonTheme: ElevatedButtonThemeData(style: buttonStyle),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: s.primary,
          minimumSize: const Size.fromHeight(48),
          side: BorderSide(color: s.outline),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusButton),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: s.surfaceContainer,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusField),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusField),
          borderSide: BorderSide(color: s.outline),
        ),
      ),
      cardTheme: CardThemeData(
        color: s.surfaceContainer,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusSheet),
          side: BorderSide(color: s.outlineVariant),
        ),
      ),
      dividerTheme: DividerThemeData(color: s.outlineVariant, thickness: 1),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: s.surfaceContainer,
        indicatorColor: s.primaryContainer,
      ),
    );
  }
}

/// Warna label status KRS (Disetujui, Menunggu, Draf). Ambil dengan
/// `Theme.of(context).extension<AppStatusColors>()!`; Ditolak memakai `colorScheme.error`.
@immutable
class AppStatusColors extends ThemeExtension<AppStatusColors> {
  const AppStatusColors({
    required this.success,
    required this.successBg,
    required this.warning,
    required this.warningBg,
    required this.neutral,
    required this.neutralBg,
  });

  final Color success, successBg, warning, warningBg, neutral, neutralBg;

  static const light = AppStatusColors(
    success: Color(0xFF2E7D32),
    successBg: Color(0xFFEDF6EE),
    warning: Color(0xFF8A5300),
    warningBg: Color(0xFFFFE2B8),
    neutral: Color(0xFF4A5B72),
    neutralBg: Color(0xFFE8ECF2),
  );

  static const dark = AppStatusColors(
    success: Color(0xFF8FD19A),
    successBg: Color(0xFF17362A),
    warning: Color(0xFFFFC870),
    warningBg: Color(0xFF4A3410),
    neutral: Color(0xFFA9B6C9),
    neutralBg: Color(0xFF222C3E),
  );

  @override
  AppStatusColors copyWith({
    Color? success,
    Color? successBg,
    Color? warning,
    Color? warningBg,
    Color? neutral,
    Color? neutralBg,
  }) => AppStatusColors(
    success: success ?? this.success,
    successBg: successBg ?? this.successBg,
    warning: warning ?? this.warning,
    warningBg: warningBg ?? this.warningBg,
    neutral: neutral ?? this.neutral,
    neutralBg: neutralBg ?? this.neutralBg,
  );

  @override
  AppStatusColors lerp(AppStatusColors? other, double t) {
    if (other == null) return this;
    return AppStatusColors(
      success: Color.lerp(success, other.success, t)!,
      successBg: Color.lerp(successBg, other.successBg, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      warningBg: Color.lerp(warningBg, other.warningBg, t)!,
      neutral: Color.lerp(neutral, other.neutral, t)!,
      neutralBg: Color.lerp(neutralBg, other.neutralBg, t)!,
    );
  }
}
