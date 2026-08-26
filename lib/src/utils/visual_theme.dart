import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Spore Print — a glade "patch" system.
/// Forest mist, lichen, tawny caps, spore discs.
class VisualTheme {
  // ---- Core hues -------------------------------------------------------
  static const Color nova = Color(0xFFC4782A); // tawny cap — primary
  static const Color flare = Color(0xFF1F3D32); // deep pine — secondary
  static const Color mint = Color(0xFF6B8F3A); // lichen — named / locked
  static const Color rose = Color(0xFFC45A3A); // false ID
  static const Color sun = Color(0xFFD4B85A); // spore cream
  static const Color sky = Color(0xFF8A9188); // fog
  static const Color plum = Color(0xFF3A2C22); // damp earth

  // ---- Neutrals --------------------------------------------------------
  static const Color canvas = Color(0xFFE6EBE0); // pale lichen
  static const Color surface = Color(0xFFF4F7F0);
  static const Color veil = Color(0xFFD8E0D4);
  static const Color ink = Color(0xFF1A2418);
  static const Color muted = Color(0xFF5E6A58);

  static const Color night = Color(0xFF101814); // canopy after dusk
  static const Color nightSurface = Color(0xFF1A241C);
  static const Color nightVeil = Color(0xFF243028);
  static const Color nightInk = Color(0xFFE6EBE0);

  static const Color _capLight = Color(0xFFE09A4A);

  // ---- Radii — mushroom caps -------------------------------------------
  static const double rXL = 28;
  static const double rL = 22;
  static const double rM = 16;
  static const double rS = 12;

  static List<BoxShadow> softShadow(bool dark) => dark
      ? const [BoxShadow(color: Color(0x66000000), blurRadius: 18, offset: Offset(0, 8))]
      : const [BoxShadow(color: Color(0x28C4782A), blurRadius: 16, offset: Offset(0, 6))];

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
        height: 1.05,
        letterSpacing: -0.4,
        color: color,
      );

  static TextStyle heading(double size, {Color? color, FontWeight w = FontWeight.w600}) =>
      GoogleFonts.fraunces(
        fontSize: size,
        fontWeight: w,
        height: 1.22,
        letterSpacing: -0.1,
        color: color,
      );

  static TextStyle body(double size, {Color? color, FontWeight w = FontWeight.w500}) =>
      GoogleFonts.figtree(fontSize: size, fontWeight: w, height: 1.5, color: color);

  static TextStyle tag(double size, {Color? color, FontWeight w = FontWeight.w700}) =>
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
      dividerColor: const Color(0x33C4782A),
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
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        elevation: 0,
        backgroundColor: nova,
        foregroundColor: Colors.white,
        shape: StadiumBorder(),
        extendedPadding: EdgeInsets.symmetric(horizontal: 22),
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
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: const StadiumBorder(),
          textStyle: GoogleFonts.figtree(fontWeight: FontWeight.w800, fontSize: 16, letterSpacing: 0.2),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: flare,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          side: const BorderSide(color: Color(0x441F3D32), width: 1.5),
          shape: const StadiumBorder(),
          textStyle: GoogleFonts.figtree(fontWeight: FontWeight.w700, fontSize: 15),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: flare,
          textStyle: GoogleFonts.figtree(fontWeight: FontWeight.w700, fontSize: 15),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: ink,
        contentTextStyle: body(14, color: Colors.white),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(rXL)),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(rXL)),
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
      primary: _capLight,
      secondary: flare,
      tertiary: mint,
      surface: nightSurface,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: scheme,
      scaffoldBackgroundColor: night,
      dividerColor: const Color(0x33E09A4A),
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
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        elevation: 0,
        backgroundColor: _capLight,
        foregroundColor: night,
        shape: StadiumBorder(),
        extendedPadding: EdgeInsets.symmetric(horizontal: 22),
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
          borderSide: const BorderSide(color: _capLight, width: 1.6),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: _capLight,
          foregroundColor: night,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: const StadiumBorder(),
          textStyle: GoogleFonts.figtree(fontWeight: FontWeight.w800, fontSize: 16),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: _capLight,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          side: const BorderSide(color: Color(0x55E09A4A), width: 1.5),
          shape: const StadiumBorder(),
          textStyle: GoogleFonts.figtree(fontWeight: FontWeight.w700, fontSize: 15),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: _capLight,
          textStyle: GoogleFonts.figtree(fontWeight: FontWeight.w700, fontSize: 15),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: nightVeil,
        contentTextStyle: body(14, color: nightInk),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(rXL)),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: nightSurface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(rXL)),
        titleTextStyle: heading(20, color: nightInk, w: FontWeight.w700),
        contentTextStyle: body(15, color: nightInk.withValues(alpha: 0.7)),
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(color: _capLight),
    );
  }

  // ---- Domain colors ---------------------------------------------------

  /// Find types used across Spore Print.
  static const List<String> cueTypes = [
    'Sketch',
    'Story',
    'Photo',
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
  static const List<String> recallLevels = ['Pin', 'Gill', 'Veil', 'Named', 'False'];

  /// Patch tracks.
  static const List<String> tracks = [
    'Habitat',
    'Cap',
    'Gills',
    'Stem',
    'Season',
    'Toxicity',
    'Lookalikes',
    'General',
  ];

  static Color getCategoryColor(String category) {
    const map = {
      'Sketch': nova,
      'Story': rose,
      'Photo': flare,
      'Number': mint,
      'Acronym': plum,
      'Rhyme': sun,
      'Chunk': Color(0xFF6A7A3A),
      'Link': Color(0xFF4A6A5A),
      'Color': Color(0xFFC46A3A),
      'Sound': sky,
      'Sequence': Color(0xFF3A5A4A),
      'Other': muted,
    };
    return map[category] ?? muted;
  }

  static Color getConditionColor(String condition) {
    switch (condition.toLowerCase()) {
      case 'pin':
        return sky;
      case 'gill':
        return flare;
      case 'veil':
        return sun;
      case 'named':
        return mint;
      case 'false':
        return rose;
      default:
        return muted;
    }
  }

  static double recallStrength(String condition) {
    switch (condition.toLowerCase()) {
      case 'pin':
        return 0.25;
      case 'gill':
        return 0.40;
      case 'veil':
        return 0.70;
      case 'named':
        return 1.0;
      case 'false':
        return 0.12;
      default:
        return 0.3;
    }
  }

  static IconData trackIcon(String track) {
    switch (track) {
      case 'Habitat':
        return Icons.park_rounded;
      case 'Cap':
        return Icons.brightness_7_rounded;
      case 'Gills':
        return Icons.tune_rounded;
      case 'Stem':
        return Icons.vertical_align_center_rounded;
      case 'Season':
        return Icons.calendar_month_rounded;
      case 'Toxicity':
        return Icons.warning_rounded;
      case 'Lookalikes':
        return Icons.compare_arrows_rounded;
      default:
        return Icons.eco_rounded;
    }
  }
}
