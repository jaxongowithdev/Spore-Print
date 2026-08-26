import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:user_screen/src/utils/visual_theme.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('recall levels', () {
    test('strength rises from wash to root', () {
      final wash = VisualTheme.recallStrength('Wash');
      final drift = VisualTheme.recallStrength('Drift');
      final soak = VisualTheme.recallStrength('Soak');
      final hold = VisualTheme.recallStrength('Hold');
      final root = VisualTheme.recallStrength('Root');

      expect(wash, lessThan(drift));
      expect(drift, lessThan(soak));
      expect(soak, lessThan(hold));
      expect(hold, lessThan(root));
      expect(root, 1.0);
    });

    test('every level has its own colour', () {
      final colours = VisualTheme.recallLevels
          .map(VisualTheme.getConditionColor)
          .toSet();
      expect(colours.length, VisualTheme.recallLevels.length);
    });

    test('unknown level falls back instead of throwing', () {
      expect(VisualTheme.recallStrength('nonsense'), greaterThan(0));
      expect(VisualTheme.getConditionColor('nonsense'), VisualTheme.muted);
    });
  });

  group('spec types and tracks', () {
    test('every spec type maps to a colour', () {
      for (final type in VisualTheme.cueTypes) {
        expect(VisualTheme.getCategoryColor(type), isA<Color>());
      }
    });

    test('every track maps to an icon', () {
      for (final track in VisualTheme.tracks) {
        expect(VisualTheme.trackIcon(track), isA<IconData>());
      }
    });
  });

  group('themes', () {
    test('light and dark both build', () {
      expect(VisualTheme.lightTheme.brightness, Brightness.light);
      expect(VisualTheme.darkTheme.brightness, Brightness.dark);
    });
  });
}
