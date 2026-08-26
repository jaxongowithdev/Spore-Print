import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Crumb Bench — a warm bakery "ticket" system.
/// Tight corners, flour-paper surfaces, serif display, cocoa ink.
class VisualTheme {
  // ---- Core hues -------------------------------------------------------
  static const Color nova = Color(0xFFB4532A); // crust terracotta — primary
  static const Color flare = Color(0xFFD4A017); // butter gold — secondary
  static const Color mint = Color(0xFF3F7A4C); // sage — success / crumb
  static const Color rose = Color(0xFFC45C5C); // berry — collapsed
  static const Color sun = Color(0xFFE8B84A); // yolk
  static const Color sky = Color(0xFF5B7C8A); // flour-blue
  static const Color plum = Color(0xFF7A4E3A); // chocolate

  // ---- Neutrals --------------------------------------------------------
  static const Color canvas = Color(0xFFF6EFE3); // flour paper (light)
  static const Color surface = Color(0xFFFFFBF4);
  static const Color veil = Color(0xFFEDE4D4);
  static const Color ink = Color(0xFF2A1F16);
  static const Color muted = Color(0xFF7A6A58);

  static const Color night = Color(0xFF16110D); // espresso (dark)
  static const Color nightSurface = Color(0xFF241C16);
  static const Color nightVeil = Color(0xFF32281F);
  static const Color nightInk = Color(0xFFF6EFE3);

  // ---- Radii — ticket / loaf, not bento pills --------------------------
  static const double rXL = 16;
  static const double rL = 12;
  static const double rM = 10;
  static const double rS = 8;

  static List<BoxShadow> softShadow(bool dark) => dark
      ? const [BoxShadow(color: Color(0x66000000), blurRadius: 10, offset: Offset(0, 4))]
      : const [BoxShadow(color: Color(0x1A5C3A1A), blurRadius: 12, offset: Offset(0, 4))];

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
      GoogleFonts.fraunces(
        fontSize: size,
        fontWeight: w,
        height: 1.12,
        letterSpacing: -0.4,
        color: color,
      );

  static TextStyle heading(double size, {Color? color, FontWeight w = FontWeight.w600}) =>
      GoogleFonts.fraunces(
        fontSize: size,
        fontWeight: w,
        height: 1.25,
        letterSpacing: -0.15,
        color: color,
      );

  static TextStyle body(double size, {Color? color, FontWeight w = FontWeight.w500}) =>
      GoogleFonts.figtree(fontSize: size, fontWeight: w, height: 1.5, color: color);

  static TextStyle tag(double size, {Color? color, FontWeight w = FontWeight.w800}) =>
      GoogleFonts.figtree(fontSize: size, fontWeight: w, letterSpacing: 1.1, color: color);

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
      dividerColor: const Color(0x1AB4532A),
      splashFactory: InkRipple.splashFactory,
      textTheme: GoogleFonts.figtreeTextTheme(ThemeData.light().textTheme)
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
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(rL)),
        extendedPadding: const EdgeInsets.symmetric(horizontal: 20),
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
          borderSide: const BorderSide(color: nova, width: 1.8),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: nova,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(rM)),
          textStyle: GoogleFonts.figtree(fontWeight: FontWeight.w700, fontSize: 16, letterSpacing: 0.2),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: nova,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          side: const BorderSide(color: Color(0x33B4532A), width: 1.5),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(rM)),
          textStyle: GoogleFonts.figtree(fontWeight: FontWeight.w700, fontSize: 15),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: nova,
          textStyle: GoogleFonts.figtree(fontWeight: FontWeight.w700, fontSize: 15),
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
      primary: const Color(0xFFE08A5A),
      secondary: flare,
      tertiary: mint,
      surface: nightSurface,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: scheme,
      scaffoldBackgroundColor: night,
      dividerColor: const Color(0x33E08A5A),
      splashFactory: InkRipple.splashFactory,
      textTheme: GoogleFonts.figtreeTextTheme(ThemeData.dark().textTheme)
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
        backgroundColor: const Color(0xFFE08A5A),
        foregroundColor: night,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(rL)),
        extendedPadding: const EdgeInsets.symmetric(horizontal: 20),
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
          borderSide: const BorderSide(color: Color(0xFFE08A5A), width: 1.8),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: const Color(0xFFE08A5A),
          foregroundColor: night,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(rM)),
          textStyle: GoogleFonts.figtree(fontWeight: FontWeight.w700, fontSize: 16),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: const Color(0xFFE08A5A),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          side: const BorderSide(color: Color(0x55E08A5A), width: 1.5),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(rM)),
          textStyle: GoogleFonts.figtree(fontWeight: FontWeight.w700, fontSize: 15),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: const Color(0xFFE08A5A),
          textStyle: GoogleFonts.figtree(fontWeight: FontWeight.w700, fontSize: 15),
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
      progressIndicatorTheme: const ProgressIndicatorThemeData(color: Color(0xFFE08A5A)),
    );
  }

  // ---- Domain colors ---------------------------------------------------

  /// Card types used across Crumb Bench.
  static const List<String> cueTypes = [
    'Ratio',
    'Story',
    'Image',
    'Number',
    'Acronym',
    'Rhyme',
    'Chunk',
    'Link',
    'Sketch',
    'Sound',
    'Sequence',
    'Other',
  ];

  /// Recall levels, weakest first.
  static const List<String> recallLevels = ['Mix', 'Proof', 'Bake', 'Crumb', 'Collapsed'];

  /// Batch tracks.
  static const List<String> tracks = [
    'Lean',
    'Enriched',
    'Laminated',
    'Preferment',
    'Flour',
    'Heat',
    'Scoring',
    'General',
  ];

  static Color getCategoryColor(String category) {
    const map = {
      'Ratio': nova,
      'Story': rose,
      'Image': flare,
      'Number': mint,
      'Acronym': plum,
      'Rhyme': sun,
      'Chunk': Color(0xFF4C8B6E),
      'Link': Color(0xFF6A7F9A),
      'Sketch': Color(0xFFC4785A),
      'Sound': Color(0xFF3F8A86),
      'Sequence': sky,
      'Other': muted,
    };
    return map[category] ?? muted;
  }

  static Color getConditionColor(String condition) {
    switch (condition.toLowerCase()) {
      case 'mix':
        return sky;
      case 'proof':
        return flare;
      case 'bake':
        return sun;
      case 'crumb':
        return mint;
      case 'collapsed':
        return rose;
      default:
        return muted;
    }
  }

  /// 0.0 – 1.0 strength used for rings and bars.
  static double recallStrength(String condition) {
    switch (condition.toLowerCase()) {
      case 'mix':
        return 0.25;
      case 'proof':
        return 0.40;
      case 'bake':
        return 0.70;
      case 'crumb':
        return 1.0;
      case 'collapsed':
        return 0.12;
      default:
        return 0.3;
    }
  }

  static IconData trackIcon(String track) {
    switch (track) {
      case 'Lean':
        return Icons.grain_rounded;
      case 'Enriched':
        return Icons.egg_rounded;
      case 'Laminated':
        return Icons.layers_rounded;
      case 'Preferment':
        return Icons.science_rounded;
      case 'Flour':
        return Icons.blur_on_rounded;
      case 'Heat':
        return Icons.local_fire_department_rounded;
      case 'Scoring':
        return Icons.content_cut_rounded;
      default:
        return Icons.bakery_dining_rounded;
    }
  }
}
