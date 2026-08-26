import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Quoin Press — a shop "galley" system.
/// Cotton paper, hairline rules, wood type, letterpress crimson.
class VisualTheme {
  // ---- Core hues -------------------------------------------------------
  static const Color nova = Color(0xFFC41E3A); // letterpress crimson — primary
  static const Color flare = Color(0xFF1E3A5F); // ink navy — secondary
  static const Color mint = Color(0xFF3F6B4A); // forest — printed / locked
  static const Color rose = Color(0xFF8B2436); // pied
  static const Color sun = Color(0xFFC4A35A); // brass furniture
  static const Color sky = Color(0xFF6E7278); // slate
  static const Color plum = Color(0xFF4A3020); // walnut type

  // ---- Neutrals --------------------------------------------------------
  static const Color canvas = Color(0xFFF3EBDD); // cotton paper
  static const Color surface = Color(0xFFFAF6EE);
  static const Color veil = Color(0xFFE8DFD0);
  static const Color ink = Color(0xFF1A1512);
  static const Color muted = Color(0xFF6B6158);

  static const Color night = Color(0xFF161310); // shop after hours
  static const Color nightSurface = Color(0xFF221C18);
  static const Color nightVeil = Color(0xFF2C241E);
  static const Color nightInk = Color(0xFFF3EBDD);

  static const Color _pressLight = Color(0xFFE85A6A);

  // ---- Radii — type blocks ---------------------------------------------
  static const double rXL = 10;
  static const double rL = 8;
  static const double rM = 6;
  static const double rS = 4;

  static List<BoxShadow> softShadow(bool dark) => dark
      ? const [BoxShadow(color: Color(0x77000000), blurRadius: 10, offset: Offset(0, 3))]
      : const [BoxShadow(color: Color(0x22000000), blurRadius: 8, offset: Offset(0, 2))];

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
      GoogleFonts.libreBodoni(
        fontSize: size,
        fontWeight: w,
        height: 1.04,
        letterSpacing: -0.2,
        color: color,
      );

  static TextStyle heading(double size, {Color? color, FontWeight w = FontWeight.w600}) =>
      GoogleFonts.libreBodoni(
        fontSize: size,
        fontWeight: w,
        height: 1.22,
        letterSpacing: 0,
        color: color,
      );

  static TextStyle body(double size, {Color? color, FontWeight w = FontWeight.w500}) =>
      GoogleFonts.ibmPlexSans(fontSize: size, fontWeight: w, height: 1.5, color: color);

  static TextStyle tag(double size, {Color? color, FontWeight w = FontWeight.w700}) =>
      GoogleFonts.ibmPlexSans(fontSize: size, fontWeight: w, letterSpacing: 1.4, color: color);

  static OutlinedBorder get blockShape =>
      RoundedRectangleBorder(borderRadius: BorderRadius.circular(rM));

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
      dividerColor: const Color(0x331A1512),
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
          borderSide: const BorderSide(color: nova, width: 1.6),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: nova,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(rM)),
          textStyle: GoogleFonts.ibmPlexSans(fontWeight: FontWeight.w700, fontSize: 16, letterSpacing: 0.3),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: flare,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          side: const BorderSide(color: Color(0x441E3A5F), width: 1.5),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(rM)),
          textStyle: GoogleFonts.ibmPlexSans(fontWeight: FontWeight.w700, fontSize: 15),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: flare,
          textStyle: GoogleFonts.ibmPlexSans(fontWeight: FontWeight.w700, fontSize: 15),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: ink,
        contentTextStyle: body(14, color: Colors.white),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(rL)),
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
      primary: _pressLight,
      secondary: flare,
      tertiary: mint,
      surface: nightSurface,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: scheme,
      scaffoldBackgroundColor: night,
      dividerColor: const Color(0x33E85A6A),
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
        backgroundColor: _pressLight,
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
          borderSide: const BorderSide(color: _pressLight, width: 1.6),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: _pressLight,
          foregroundColor: night,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(rM)),
          textStyle: GoogleFonts.ibmPlexSans(fontWeight: FontWeight.w700, fontSize: 16),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: _pressLight,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          side: const BorderSide(color: Color(0x55E85A6A), width: 1.5),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(rM)),
          textStyle: GoogleFonts.ibmPlexSans(fontWeight: FontWeight.w700, fontSize: 15),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: _pressLight,
          textStyle: GoogleFonts.ibmPlexSans(fontWeight: FontWeight.w700, fontSize: 15),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: nightVeil,
        contentTextStyle: body(14, color: nightInk),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(rL)),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: nightSurface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(rL)),
        titleTextStyle: heading(20, color: nightInk, w: FontWeight.w700),
        contentTextStyle: body(15, color: nightInk.withValues(alpha: 0.7)),
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(color: _pressLight),
    );
  }

  // ---- Domain colors ---------------------------------------------------

  /// Sort types used across Quoin Press.
  static const List<String> cueTypes = [
    'Cut',
    'Story',
    'Plate',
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
  static const List<String> recallLevels = ['Fresh', 'Set', 'Proofed', 'Printed', 'Pied'];

  /// Galley tracks.
  static const List<String> tracks = [
    'Type',
    'Ink',
    'Press',
    'Paper',
    'History',
    'Tools',
    'Binding',
    'General',
  ];

  static Color getCategoryColor(String category) {
    const map = {
      'Cut': nova,
      'Story': rose,
      'Plate': flare,
      'Number': mint,
      'Acronym': plum,
      'Rhyme': sun,
      'Chunk': Color(0xFF6A4A2A),
      'Link': Color(0xFF4A5A6A),
      'Color': Color(0xFFC45A3A),
      'Sound': sky,
      'Sequence': Color(0xFF3A4A3A),
      'Other': muted,
    };
    return map[category] ?? muted;
  }

  static Color getConditionColor(String condition) {
    switch (condition.toLowerCase()) {
      case 'fresh':
        return sky;
      case 'set':
        return flare;
      case 'proofed':
        return sun;
      case 'printed':
        return mint;
      case 'pied':
        return rose;
      default:
        return muted;
    }
  }

  static double recallStrength(String condition) {
    switch (condition.toLowerCase()) {
      case 'fresh':
        return 0.25;
      case 'set':
        return 0.40;
      case 'proofed':
        return 0.70;
      case 'printed':
        return 1.0;
      case 'pied':
        return 0.12;
      default:
        return 0.3;
    }
  }

  static IconData trackIcon(String track) {
    switch (track) {
      case 'Type':
        return Icons.font_download_rounded;
      case 'Ink':
        return Icons.format_color_fill_rounded;
      case 'Press':
        return Icons.print_rounded;
      case 'Paper':
        return Icons.description_rounded;
      case 'History':
        return Icons.menu_book_rounded;
      case 'Tools':
        return Icons.handyman_rounded;
      case 'Binding':
        return Icons.book_rounded;
      default:
        return Icons.grid_view_rounded;
    }
  }
}
