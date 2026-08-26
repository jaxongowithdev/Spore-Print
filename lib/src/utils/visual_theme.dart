import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Lumen Tray — a darkroom "tray" system.
/// Gelatin paper, safelight amber, film-frame corners, quiet type.
class VisualTheme {
  // ---- Core hues -------------------------------------------------------
  static const Color nova = Color(0xFFE85D04); // safelight — primary
  static const Color flare = Color(0xFF3A7CA5); // cyanotype — secondary
  static const Color mint = Color(0xFF3D7A5A); // selenium — print / locked
  static const Color rose = Color(0xFFC43A3A); // burn — miss
  static const Color sun = Color(0xFFF0C14A); // highlight
  static const Color sky = Color(0xFF6B7C8A); // silver halide
  static const Color plum = Color(0xFF7A3A5A); // magenta toner

  // ---- Neutrals --------------------------------------------------------
  static const Color canvas = Color(0xFFF4F0EA); // gelatin paper
  static const Color surface = Color(0xFFFBFAF7);
  static const Color veil = Color(0xFFE8E4DC);
  static const Color ink = Color(0xFF1A1A1E);
  static const Color muted = Color(0xFF6B6864);

  static const Color night = Color(0xFF0E0E12); // darkroom
  static const Color nightSurface = Color(0xFF1A1A20);
  static const Color nightVeil = Color(0xFF26262E);
  static const Color nightInk = Color(0xFFF4F0EA);

  // ---- Radii — film-frame corners --------------------------------------
  static const double rXL = 14;
  static const double rL = 12;
  static const double rM = 10;
  static const double rS = 8;

  static List<BoxShadow> softShadow(bool dark) => dark
      ? const [BoxShadow(color: Color(0x88000000), blurRadius: 14, offset: Offset(0, 4))]
      : const [BoxShadow(color: Color(0x1AE85D04), blurRadius: 12, offset: Offset(0, 5))];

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
      GoogleFonts.dmSerifDisplay(
        fontSize: size,
        fontWeight: w,
        height: 1.08,
        letterSpacing: -0.3,
        color: color,
      );

  static TextStyle heading(double size, {Color? color, FontWeight w = FontWeight.w600}) =>
      GoogleFonts.dmSerifDisplay(
        fontSize: size,
        fontWeight: w,
        height: 1.22,
        letterSpacing: -0.1,
        color: color,
      );

  static TextStyle body(double size, {Color? color, FontWeight w = FontWeight.w500}) =>
      GoogleFonts.atkinsonHyperlegible(fontSize: size, fontWeight: w, height: 1.48, color: color);

  static TextStyle tag(double size, {Color? color, FontWeight w = FontWeight.w800}) =>
      GoogleFonts.atkinsonHyperlegible(fontSize: size, fontWeight: w, letterSpacing: 1.4, color: color);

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
      dividerColor: const Color(0x22E85D04),
      splashFactory: InkRipple.splashFactory,
      textTheme: GoogleFonts.atkinsonHyperlegibleTextTheme(ThemeData.light().textTheme)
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
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(rXL)),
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
          textStyle: GoogleFonts.atkinsonHyperlegible(fontWeight: FontWeight.w800, fontSize: 16, letterSpacing: 0.2),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: nova,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          side: const BorderSide(color: Color(0x44E85D04), width: 1.5),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(rM)),
          textStyle: GoogleFonts.atkinsonHyperlegible(fontWeight: FontWeight.w800, fontSize: 15),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: nova,
          textStyle: GoogleFonts.atkinsonHyperlegible(fontWeight: FontWeight.w800, fontSize: 15),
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
      primary: const Color(0xFFF0A04A),
      secondary: flare,
      tertiary: mint,
      surface: nightSurface,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: scheme,
      scaffoldBackgroundColor: night,
      dividerColor: const Color(0x33F0A04A),
      splashFactory: InkRipple.splashFactory,
      textTheme: GoogleFonts.atkinsonHyperlegibleTextTheme(ThemeData.dark().textTheme)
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
        backgroundColor: const Color(0xFFF0A04A),
        foregroundColor: const Color(0xFF0E0E12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(rXL)),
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
          borderSide: const BorderSide(color: Color(0xFFF0A04A), width: 1.6),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: const Color(0xFFF0A04A),
          foregroundColor: night,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(rM)),
          textStyle: GoogleFonts.atkinsonHyperlegible(fontWeight: FontWeight.w800, fontSize: 16),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: const Color(0xFFF0A04A),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          side: const BorderSide(color: Color(0x55F0A04A), width: 1.5),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(rM)),
          textStyle: GoogleFonts.atkinsonHyperlegible(fontWeight: FontWeight.w800, fontSize: 15),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: const Color(0xFFF0A04A),
          textStyle: GoogleFonts.atkinsonHyperlegible(fontWeight: FontWeight.w800, fontSize: 15),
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
      progressIndicatorTheme: const ProgressIndicatorThemeData(color: Color(0xFFF0A04A)),
    );
  }

  // ---- Domain colors ---------------------------------------------------

  /// Frame types used across Lumen Tray.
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
  static const List<String> recallLevels = ['Latent', 'Dip', 'Rinse', 'Print', 'Burn'];

  /// Tray tracks.
  static const List<String> tracks = [
    'Cameras',
    'Films',
    'Chemistry',
    'Exposure',
    'Printing',
    'History',
    'Lenses',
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
      'Chunk': Color(0xFF5A6B4C),
      'Link': Color(0xFF5A6A8A),
      'Color': Color(0xFF8A5A3A),
      'Sound': sky,
      'Sequence': Color(0xFF3A5A6A),
      'Other': muted,
    };
    return map[category] ?? muted;
  }

  static Color getConditionColor(String condition) {
    switch (condition.toLowerCase()) {
      case 'latent':
        return sky;
      case 'dip':
        return flare;
      case 'rinse':
        return sun;
      case 'print':
        return mint;
      case 'burn':
        return rose;
      default:
        return muted;
    }
  }

  static double recallStrength(String condition) {
    switch (condition.toLowerCase()) {
      case 'latent':
        return 0.25;
      case 'dip':
        return 0.40;
      case 'rinse':
        return 0.70;
      case 'print':
        return 1.0;
      case 'burn':
        return 0.12;
      default:
        return 0.3;
    }
  }

  static IconData trackIcon(String track) {
    switch (track) {
      case 'Cameras':
        return Icons.camera_alt_rounded;
      case 'Films':
        return Icons.camera_roll_rounded;
      case 'Chemistry':
        return Icons.science_rounded;
      case 'Exposure':
        return Icons.shutter_speed_rounded;
      case 'Printing':
        return Icons.print_rounded;
      case 'History':
        return Icons.history_edu_rounded;
      case 'Lenses':
        return Icons.camera_rounded;
      default:
        return Icons.photo_rounded;
    }
  }
}
