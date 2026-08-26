import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:user_screen/src/utils/visual_theme.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('recall levels', () {
    test('strength rises from shatter to core', () {
      final shatter = VisualTheme.recallStrength('Shatter');
      final chip = VisualTheme.recallStrength('Chip');
      final split = VisualTheme.recallStrength('Split');
      final face = VisualTheme.recallStrength('Face');
      final core = VisualTheme.recallStrength('Core');

      expect(shatter, lessThan(chip));
      expect(chip, lessThan(split));
      expect(split, lessThan(face));
      expect(face, lessThan(core));
      expect(core, 1.0);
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

  group('chip types and tracks', () {
    test('every chip type maps to a colour', () {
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
