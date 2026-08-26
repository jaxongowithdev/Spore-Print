import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Quarry Card — a cool field-notebook "stratum" system.
/// Sharp corners, slate surfaces, geometric headings, granite ink.
class VisualTheme {
  // ---- Core hues -------------------------------------------------------
  static const Color nova = Color(0xFF2C5F7C); // slate blue — primary
  static const Color flare = Color(0xFFC46A2A); // iron rust — secondary
  static const Color mint = Color(0xFF4A7C59); // moss — success / core
  static const Color rose = Color(0xFFB54A4A); // hematite — shatter
  static const Color sun = Color(0xFFC9A227); // pyrite
  static const Color sky = Color(0xFF5A8FA8); // glacier
  static const Color plum = Color(0xFF6B4E8A); // amethyst

  // ---- Neutrals --------------------------------------------------------
  static const Color canvas = Color(0xFFE8EDF0); // field-notebook gray
  static const Color surface = Color(0xFFF4F7F8);
  static const Color veil = Color(0xFFDCE3E8);
  static const Color ink = Color(0xFF1A242C);
  static const Color muted = Color(0xFF5C6B75);

  static const Color night = Color(0xFF0E1418); // mine dark
  static const Color nightSurface = Color(0xFF172027);
  static const Color nightVeil = Color(0xFF243038);
  static const Color nightInk = Color(0xFFE8EDF0);

  // ---- Radii — sharp strata, field-notebook edges ----------------------
  static const double rXL = 10;
  static const double rL = 8;
  static const double rM = 6;
  static const double rS = 4;

  static List<BoxShadow> softShadow(bool dark) => dark
      ? const [BoxShadow(color: Color(0x66000000), blurRadius: 8, offset: Offset(0, 3))]
      : const [BoxShadow(color: Color(0x142C5F7C), blurRadius: 8, offset: Offset(0, 3))];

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
      GoogleFonts.syne(
        fontSize: size,
        fontWeight: w,
        height: 1.1,
        letterSpacing: -0.5,
        color: color,
      );

  static TextStyle heading(double size, {Color? color, FontWeight w = FontWeight.w600}) =>
      GoogleFonts.syne(
        fontSize: size,
        fontWeight: w,
        height: 1.22,
        letterSpacing: -0.2,
        color: color,
      );

  static TextStyle body(double size, {Color? color, FontWeight w = FontWeight.w500}) =>
      GoogleFonts.ibmPlexSans(fontSize: size, fontWeight: w, height: 1.5, color: color);

  static TextStyle tag(double size, {Color? color, FontWeight w = FontWeight.w700}) =>
      GoogleFonts.ibmPlexSans(fontSize: size, fontWeight: w, letterSpacing: 1.4, color: color);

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
      dividerColor: const Color(0x1A2C5F7C),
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
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        elevation: 0,
        backgroundColor: nova,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(rM)),
        extendedPadding: const EdgeInsets.symmetric(horizontal: 18),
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
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: nova,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(rM)),
          textStyle: GoogleFonts.ibmPlexSans(fontWeight: FontWeight.w700, fontSize: 16, letterSpacing: 0.3),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: nova,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          side: const BorderSide(color: Color(0x332C5F7C), width: 1.4),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(rM)),
          textStyle: GoogleFonts.ibmPlexSans(fontWeight: FontWeight.w700, fontSize: 15),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: nova,
          textStyle: GoogleFonts.ibmPlexSans(fontWeight: FontWeight.w700, fontSize: 15),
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
      primary: const Color(0xFF7BA3BC),
      secondary: flare,
      tertiary: mint,
      surface: nightSurface,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: scheme,
      scaffoldBackgroundColor: night,
      dividerColor: const Color(0x337BA3BC),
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
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        elevation: 0,
        backgroundColor: const Color(0xFF7BA3BC),
        foregroundColor: night,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(rM)),
        extendedPadding: const EdgeInsets.symmetric(horizontal: 18),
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
          borderSide: const BorderSide(color: Color(0xFF7BA3BC), width: 1.6),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: const Color(0xFF7BA3BC),
          foregroundColor: night,
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(rM)),
          textStyle: GoogleFonts.ibmPlexSans(fontWeight: FontWeight.w700, fontSize: 16),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: const Color(0xFF7BA3BC),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          side: const BorderSide(color: Color(0x557BA3BC), width: 1.4),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(rM)),
          textStyle: GoogleFonts.ibmPlexSans(fontWeight: FontWeight.w700, fontSize: 15),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: const Color(0xFF7BA3BC),
          textStyle: GoogleFonts.ibmPlexSans(fontWeight: FontWeight.w700, fontSize: 15),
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
      progressIndicatorTheme: const ProgressIndicatorThemeData(color: Color(0xFF7BA3BC)),
    );
  }

  // ---- Domain colors ---------------------------------------------------

  /// Chip types used across Quarry Card.
  static const List<String> cueTypes = [
    'Sketch',
    'Story',
    'Image',
    'Number',
    'Acronym',
    'Rhyme',
    'Chunk',
    'Link',
    'Hardness',
    'Sound',
    'Sequence',
    'Other',
  ];

  /// Recall levels, weakest first.
  static const List<String> recallLevels = ['Chip', 'Split', 'Face', 'Core', 'Shatter'];

  /// Site tracks.
  static const List<String> tracks = [
    'Igneous',
    'Sedimentary',
    'Metamorphic',
    'Fossils',
    'Minerals',
    'Landforms',
    'Tools',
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
      'Chunk': Color(0xFF4C8B6E),
      'Link': Color(0xFF6A7F9A),
      'Hardness': Color(0xFF8A6A4A),
      'Sound': Color(0xFF3F8A86),
      'Sequence': sky,
      'Other': muted,
    };
    return map[category] ?? muted;
  }

  static Color getConditionColor(String condition) {
    switch (condition.toLowerCase()) {
      case 'chip':
        return sky;
      case 'split':
        return flare;
      case 'face':
        return sun;
      case 'core':
        return mint;
      case 'shatter':
        return rose;
      default:
        return muted;
    }
  }

  /// 0.0 – 1.0 strength used for rings and bars.
  static double recallStrength(String condition) {
    switch (condition.toLowerCase()) {
      case 'chip':
        return 0.25;
      case 'split':
        return 0.40;
      case 'face':
        return 0.70;
      case 'core':
        return 1.0;
      case 'shatter':
        return 0.12;
      default:
        return 0.3;
    }
  }

  static IconData trackIcon(String track) {
    switch (track) {
      case 'Igneous':
        return Icons.local_fire_department_rounded;
      case 'Sedimentary':
        return Icons.layers_rounded;
      case 'Metamorphic':
        return Icons.change_history_rounded;
      case 'Fossils':
        return Icons.pets_rounded;
      case 'Minerals':
        return Icons.diamond_rounded;
      case 'Landforms':
        return Icons.terrain_rounded;
      case 'Tools':
        return Icons.hardware_rounded;
      default:
        return Icons.hexagon_rounded;
    }
  }
}
