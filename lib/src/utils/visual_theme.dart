import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Kiln Slip — a studio "kiln" system.
/// Grog clay, celadon drips, kiln windows, potter type.
class VisualTheme {
  // ---- Core hues -------------------------------------------------------
  static const Color nova = Color(0xFFC45C32); // terracotta — primary
  static const Color flare = Color(0xFF2C4A7A); // cobalt glaze — secondary
  static const Color mint = Color(0xFF5A8A72); // celadon — gloss / locked
  static const Color rose = Color(0xFFB84A42); // dunt
  static const Color sun = Color(0xFFD4A04A); // ochre
  static const Color sky = Color(0xFF7A8490); // ash
  static const Color plum = Color(0xFF5A3028); // iron oxide

  // ---- Neutrals --------------------------------------------------------
  static const Color canvas = Color(0xFFEDE4D6); // grog clay
  static const Color surface = Color(0xFFF7F1E8);
  static const Color veil = Color(0xFFE4D8C8);
  static const Color ink = Color(0xFF2A1C16);
  static const Color muted = Color(0xFF7A6A5C);

  static const Color night = Color(0xFF1C1612); // studio after hours
  static const Color nightSurface = Color(0xFF281E18);
  static const Color nightVeil = Color(0xFF342820);
  static const Color nightInk = Color(0xFFEDE4D6);

  // ---- Radii — kiln windows --------------------------------------------
  static const double rXL = 20;
  static const double rL = 16;
  static const double rM = 12;
  static const double rS = 10;

  static List<BoxShadow> softShadow(bool dark) => dark
      ? const [BoxShadow(color: Color(0x77000000), blurRadius: 14, offset: Offset(0, 5))]
      : const [BoxShadow(color: Color(0x28C45C32), blurRadius: 12, offset: Offset(0, 4))];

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
      GoogleFonts.cormorantGaramond(
        fontSize: size,
        fontWeight: w,
        height: 1.04,
        letterSpacing: -0.3,
        color: color,
      );

  static TextStyle heading(double size, {Color? color, FontWeight w = FontWeight.w600}) =>
      GoogleFonts.cormorantGaramond(
        fontSize: size,
        fontWeight: w,
        height: 1.2,
        letterSpacing: -0.08,
        color: color,
      );

  static TextStyle body(double size, {Color? color, FontWeight w = FontWeight.w500}) =>
      GoogleFonts.karla(fontSize: size, fontWeight: w, height: 1.5, color: color);

  static TextStyle tag(double size, {Color? color, FontWeight w = FontWeight.w700}) =>
      GoogleFonts.karla(fontSize: size, fontWeight: w, letterSpacing: 1.2, color: color);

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
      dividerColor: const Color(0x33C45C32),
      splashFactory: InkRipple.splashFactory,
      textTheme: GoogleFonts.karlaTextTheme(ThemeData.light().textTheme)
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
        shape: const StadiumBorder(),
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
          textStyle: GoogleFonts.karla(fontWeight: FontWeight.w800, fontSize: 16, letterSpacing: 0.2),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: flare,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          side: const BorderSide(color: Color(0x442C4A7A), width: 1.5),
          shape: const StadiumBorder(),
          textStyle: GoogleFonts.karla(fontWeight: FontWeight.w700, fontSize: 15),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: flare,
          textStyle: GoogleFonts.karla(fontWeight: FontWeight.w700, fontSize: 15),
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
      textTheme: GoogleFonts.karlaTextTheme(ThemeData.dark().textTheme)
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
        backgroundColor: Color(0xFFE08A5A),
        foregroundColor: Color(0xFF1C1612),
        shape: StadiumBorder(),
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
          borderSide: const BorderSide(color: Color(0xFFE08A5A), width: 1.6),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: const Color(0xFFE08A5A),
          foregroundColor: night,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: const StadiumBorder(),
          textStyle: GoogleFonts.karla(fontWeight: FontWeight.w800, fontSize: 16),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: const Color(0xFFE08A5A),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          side: const BorderSide(color: Color(0x55E08A5A), width: 1.5),
          shape: const StadiumBorder(),
          textStyle: GoogleFonts.karla(fontWeight: FontWeight.w700, fontSize: 15),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: const Color(0xFFE08A5A),
          textStyle: GoogleFonts.karla(fontWeight: FontWeight.w700, fontSize: 15),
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
      progressIndicatorTheme: const ProgressIndicatorThemeData(color: Color(0xFFE08A5A)),
    );
  }

  // ---- Domain colors ---------------------------------------------------

  /// Ware types used across Kiln Slip.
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
  static const List<String> recallLevels = ['Leather', 'Bone', 'Bisque', 'Gloss', 'Dunt'];

  /// Kiln tracks.
  static const List<String> tracks = [
    'Clay',
    'Form',
    'Firing',
    'Tools',
    'History',
    'Defects',
    'Surface',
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
      'Chunk': Color(0xFF8A5A3A),
      'Link': Color(0xFF5A6A5A),
      'Color': Color(0xFFC47A4A),
      'Sound': sky,
      'Sequence': Color(0xFF4A5A4A),
      'Other': muted,
    };
    return map[category] ?? muted;
  }

  static Color getConditionColor(String condition) {
    switch (condition.toLowerCase()) {
      case 'leather':
        return sky;
      case 'bone':
        return flare;
      case 'bisque':
        return sun;
      case 'gloss':
        return mint;
      case 'dunt':
        return rose;
      default:
        return muted;
    }
  }

  static double recallStrength(String condition) {
    switch (condition.toLowerCase()) {
      case 'leather':
        return 0.25;
      case 'bone':
        return 0.40;
      case 'bisque':
        return 0.70;
      case 'gloss':
        return 1.0;
      case 'dunt':
        return 0.12;
      default:
        return 0.3;
    }
  }

  static IconData trackIcon(String track) {
    switch (track) {
      case 'Clay':
        return Icons.landscape_rounded;
      case 'Form':
        return Icons.view_in_ar_rounded;
      case 'Firing':
        return Icons.local_fire_department_rounded;
      case 'Tools':
        return Icons.handyman_rounded;
      case 'History':
        return Icons.history_edu_rounded;
      case 'Defects':
        return Icons.report_rounded;
      case 'Surface':
        return Icons.layers_rounded;
      default:
        return Icons.brush_rounded;
    }
  }
}
