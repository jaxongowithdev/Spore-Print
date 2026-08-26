import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:user_screen/src/utils/visual_theme.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('recall levels', () {
    test('strength rises from burn to print', () {
      final burn = VisualTheme.recallStrength('Burn');
      final latent = VisualTheme.recallStrength('Latent');
      final dip = VisualTheme.recallStrength('Dip');
      final rinse = VisualTheme.recallStrength('Rinse');
      final printLevel = VisualTheme.recallStrength('Print');

      expect(burn, lessThan(latent));
      expect(latent, lessThan(dip));
      expect(dip, lessThan(rinse));
      expect(rinse, lessThan(printLevel));
      expect(printLevel, 1.0);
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

  group('frame types and tracks', () {
    test('every frame type maps to a colour', () {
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
