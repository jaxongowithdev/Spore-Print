import 'package:flutter_test/flutter_test.dart';
import 'package:user_screen/src/models/container_model.dart';
import 'package:user_screen/src/models/inventory_item_model.dart';
import 'package:user_screen/src/models/user_preferences.dart';

void main() {
  test('site survives a map round trip', () {
    final site = ContainerModel(
      id: 3,
      name: 'Common rock types',
      code: 'QRY-01',
      room: 'Igneous',
      shelf: 'Sample',
      capacity: 8,
    );
    final back = ContainerModel.fromMap(site.toMap());
    expect(back.name, site.name);
    expect(back.code, site.code);
    expect(back.room, site.room);
    expect(back.capacity, 8);
  });

  test('chip defaults to Chip and survives a map round trip', () {
    final chip = InventoryItemModel(
      id: 9,
      containerId: 3,
      name: 'Coarse crystals, salt-and-pepper look',
      category: 'Image',
      notes: 'Granite — a kitchen counter of black specks.',
    );
    expect(chip.condition, 'Chip');

    final back = InventoryItemModel.fromMap(chip.toMap());
    expect(back.name, chip.name);
    expect(back.category, 'Image');
    expect(back.condition, 'Chip');
    expect(back.isFavorite, isFalse);
  });

  test('copyWith bumps reps without losing the rest', () {
    final chip = InventoryItemModel(containerId: 1, name: 'x', category: 'Sketch');
    final drilled = chip.copyWith(quantity: chip.quantity + 1, condition: 'Core');
    expect(drilled.quantity, chip.quantity + 1);
    expect(drilled.condition, 'Core');
    expect(drilled.name, 'x');
  });

  test('preferences default to the site prefix', () {
    final prefs = UserPreferences();
    expect(prefs.defaultBoxPrefix, 'QRY');
    expect(prefs.capacityUnit, 'chips');
    expect(prefs.showOnboarding, isTrue);
    expect(UserPreferences.fromMap(prefs.toMap()).theme, 'system');
  });
}
