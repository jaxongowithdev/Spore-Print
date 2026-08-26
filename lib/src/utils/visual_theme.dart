import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Skip Morse — a radio "net" system.
/// Panel cream, bakelite, phosphor ticks, shack type.
class VisualTheme {
  // ---- Core hues -------------------------------------------------------
  static const Color nova = Color(0xFF2ECF6E); // phosphor — primary
  static const Color flare = Color(0xFF243656); // navy panel — secondary
  static const Color mint = Color(0xFF3D8A6A); // solid copy / locked
  static const Color rose = Color(0xFFD4524A); // QRM
  static const Color sun = Color(0xFFE0A84A); // amber dial
  static const Color sky = Color(0xFF5A8AAA); // CRT blue
  static const Color plum = Color(0xFF3A2418); // bakelite

  // ---- Neutrals --------------------------------------------------------
  static const Color canvas = Color(0xFFE6E4DC); // panel cream
  static const Color surface = Color(0xFFF2F0E8);
  static const Color veil = Color(0xFFD8D4C8);
  static const Color ink = Color(0xFF1A1E24);
  static const Color muted = Color(0xFF6A7068);

  static const Color night = Color(0xFF0A100E); // shack after hours
  static const Color nightSurface = Color(0xFF121A16);
  static const Color nightVeil = Color(0xFF1A2420);
  static const Color nightInk = Color(0xFF9AF0B8);

  // ---- Radii — radio chassis -------------------------------------------
  static const double rXL = 12;
  static const double rL = 10;
  static const double rM = 8;
  static const double rS = 4;

  static List<BoxShadow> softShadow(bool dark) => dark
      ? const [BoxShadow(color: Color(0x88000000), blurRadius: 10, offset: Offset(0, 4))]
      : const [BoxShadow(color: Color(0x33243656), blurRadius: 8, offset: Offset(0, 3))];

  static Color surfaceOf(BuildContext c) =>
      Theme.of(c).brightness == Brightness.dark ? nightSurface : surface;

  static Color veilOf(BuildContext c) =>
      Theme.of(c).brightness == Brightness.dark ? nightVeil : veil;

  static Color inkOf(BuildContext c) =>
      Theme.of(c).brightness == Brightness.dark ? nightInk : ink;

  static Color mutedOf(BuildContext c) => Theme.of(c).brightness == Brightness.dark
      ? nightInk.withValues(alpha: 0.62)
      : muted;

  // ---- Type ------------------------------------------------------------
  static TextStyle display(double size, {Color? color, FontWeight w = FontWeight.w700}) =>
      GoogleFonts.oxanium(
        fontSize: size,
        fontWeight: w,
        height: 1.05,
        letterSpacing: -0.3,
        color: color,
      );

  static TextStyle heading(double size, {Color? color, FontWeight w = FontWeight.w600}) =>
      GoogleFonts.oxanium(
        fontSize: size,
        fontWeight: w,
        height: 1.2,
        letterSpacing: -0.1,
        color: color,
      );

  static TextStyle body(double size, {Color? color, FontWeight w = FontWeight.w500}) =>
      GoogleFonts.ibmPlexSans(fontSize: size, fontWeight: w, height: 1.48, color: color);

  static TextStyle tag(double size, {Color? color, FontWeight w = FontWeight.w700}) =>
      GoogleFonts.ibmPlexMono(fontSize: size, fontWeight: w, letterSpacing: 1.4, color: color);

  // ---- Themes ----------------------------------------------------------
  static ThemeData get lightTheme {
    final scheme = ColorScheme.fromSeed(
      seedColor: nova,
      brightness: Brightness.light,
      primary: nova,
      secondary: flare,
      tertiary: mint,
      surface: surface,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      colorScheme: scheme,
      scaffoldBackgroundColor: canvas,
      dividerColor: const Color(0x33243656),
      splashFactory: InkRipple.splashFactory,
      textTheme: GoogleFonts.ibmPlexSansTextTheme(ThemeData.light().textTheme)
          .apply(bodyColor: ink, displayColor: ink),
      cardTheme: CardThemeData(
        elevation: 0,
        color: surface,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(rL)),
      ),
      appBarTheme: AppBarTheme(
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: ink,
        titleTextStyle: heading(24, color: ink, w: FontWeight.w700),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        elevation: 0,
        backgroundColor: nova,
        foregroundColor: Color(0xFF0A100E),
        shape: CircleBorder(),
        extendedPadding: EdgeInsets.symmetric(horizontal: 20),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: veil,
        labelStyle: body(14, color: muted),
        hintStyle: body(14, color: muted.withValues(alpha: 0.7)),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(rM), borderSide: BorderSide.none),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(rM), borderSide: BorderSide.none),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(rM),
          borderSide: const BorderSide(color: nova, width: 1.6),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: nova,
          foregroundColor: const Color(0xFF0A100E),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(rM)),
          textStyle: GoogleFonts.oxanium(fontWeight: FontWeight.w800, fontSize: 16, letterSpacing: 0.4),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: flare,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          side: const BorderSide(color: Color(0x44243656), width: 1.5),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(rM)),
          textStyle: GoogleFonts.oxanium(fontWeight: FontWeight.w700, fontSize: 15),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: flare,
          textStyle: GoogleFonts.oxanium(fontWeight: FontWeight.w700, fontSize: 15),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: ink,
        contentTextStyle: body(14, color: Colors.white),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(rM)),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(rL)),
        titleTextStyle: heading(20, color: ink, w: FontWeight.w700),
        contentTextStyle: body(15, color: muted),
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(color: nova),
    );
  }

  static ThemeData get darkTheme {
    final scheme = ColorScheme.fromSeed(
      seedColor: nova,
      brightness: Brightness.dark,
      primary: const Color(0xFF5AE08A),
      secondary: flare,
      tertiary: mint,
      surface: nightSurface,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: scheme,
      scaffoldBackgroundColor: night,
      dividerColor: const Color(0x335AE08A),
      splashFactory: InkRipple.splashFactory,
      textTheme: GoogleFonts.ibmPlexSansTextTheme(ThemeData.dark().textTheme)
          .apply(bodyColor: nightInk, displayColor: nightInk),
      cardTheme: CardThemeData(
        elevation: 0,
        color: nightSurface,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(rL)),
      ),
      appBarTheme: AppBarTheme(
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: nightInk,
        titleTextStyle: heading(24, color: nightInk, w: FontWeight.w700),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        elevation: 0,
        backgroundColor: Color(0xFF5AE08A),
        foregroundColor: Color(0xFF0A100E),
        shape: CircleBorder(),
        extendedPadding: EdgeInsets.symmetric(horizontal: 20),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: nightVeil,
        labelStyle: body(14, color: nightInk.withValues(alpha: 0.6)),
        hintStyle: body(14, color: nightInk.withValues(alpha: 0.4)),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(rM), borderSide: BorderSide.none),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(rM), borderSide: BorderSide.none),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(rM),
          borderSide: const BorderSide(color: Color(0xFF5AE08A), width: 1.6),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: const Color(0xFF5AE08A),
          foregroundColor: night,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(rM)),
          textStyle: GoogleFonts.oxanium(fontWeight: FontWeight.w800, fontSize: 16),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: const Color(0xFF5AE08A),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          side: const BorderSide(color: Color(0x555AE08A), width: 1.5),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(rM)),
          textStyle: GoogleFonts.oxanium(fontWeight: FontWeight.w700, fontSize: 15),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: const Color(0xFF5AE08A),
          textStyle: GoogleFonts.oxanium(fontWeight: FontWeight.w700, fontSize: 15),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: nightVeil,
        contentTextStyle: body(14, color: nightInk),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(rM)),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: nightSurface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(rL)),
        titleTextStyle: heading(20, color: nightInk, w: FontWeight.w700),
        contentTextStyle: body(15, color: nightInk.withValues(alpha: 0.7)),
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(color: Color(0xFF5AE08A)),
    );
  }

  // ---- Domain colors ---------------------------------------------------

  /// Call types used across Skip Morse.
  static const List<String> cueTypes = [
    'Sketch',
    'Story',
    'Image',
    'Number',
    'Acronym',
    'Rhyme',
    'Chunk',
    'Link',
    'Color',
    'Sound',
    'Sequence',
    'Other',
  ];

  /// Recall levels, weakest first.
  static const List<String> recallLevels = ['Hash', 'Fade', 'Copy', 'Solid', 'QRM'];

  /// Net tracks.
  static const List<String> tracks = [
    'HF',
    'VHF',
    'CW',
    'Phone',
    'Digital',
    'Antennas',
    'Rules',
    'General',
  ];

  static Color getCategoryColor(String category) {
    const map = {
      'Sketch': nova,
      'Story': rose,
      'Image': flare,
      'Number': mint,
      'Acronym': plum,
      'Rhyme': sun,
      'Chunk': Color(0xFF4A6A5A),
      'Link': Color(0xFF3A5A7A),
      'Color': Color(0xFF2A8A5A),
      'Sound': sky,
      'Sequence': Color(0xFF3A4A3A),
      'Other': muted,
    };
    return map[category] ?? muted;
  }

  static Color getConditionColor(String condition) {
    switch (condition.toLowerCase()) {
      case 'hash':
        return sky;
      case 'fade':
        return flare;
      case 'copy':
        return sun;
      case 'solid':
        return mint;
      case 'qrm':
        return rose;
      default:
        return muted;
    }
  }

  static double recallStrength(String condition) {
    switch (condition.toLowerCase()) {
      case 'hash':
        return 0.25;
      case 'fade':
        return 0.40;
      case 'copy':
        return 0.70;
      case 'solid':
        return 1.0;
      case 'qrm':
        return 0.12;
      default:
        return 0.3;
    }
  }

  static IconData trackIcon(String track) {
    switch (track) {
      case 'HF':
        return Icons.waves_rounded;
      case 'VHF':
        return Icons.cell_tower_rounded;
      case 'CW':
        return Icons.graphic_eq_rounded;
      case 'Phone':
        return Icons.call_rounded;
      case 'Digital':
        return Icons.memory_rounded;
      case 'Antennas':
        return Icons.settings_input_antenna_rounded;
      case 'Rules':
        return Icons.gavel_rounded;
      default:
        return Icons.radio_rounded;
    }
  }
}
