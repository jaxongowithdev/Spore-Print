import 'package:flutter_test/flutter_test.dart';
import 'package:user_screen/src/models/container_model.dart';
import 'package:user_screen/src/models/inventory_item_model.dart';
import 'package:user_screen/src/models/user_preferences.dart';

void main() {
  test('patch survives a map round trip', () {
    final patch = ContainerModel(
      id: 3,
      name: 'Wood regulars',
      code: 'SPR-01',
      room: 'Habitat',
      shelf: 'Spot',
      capacity: 8,
    );
    final back = ContainerModel.fromMap(patch.toMap());
    expect(back.name, patch.name);
    expect(back.code, patch.code);
    expect(back.room, patch.room);
    expect(back.capacity, 8);
  });

  test('find defaults to Pin and survives a map round trip', () {
    final find = InventoryItemModel(
      id: 9,
      containerId: 3,
      name: 'A honeycomb sponge in a burnt woodlot',
      category: 'Photo',
      notes: 'Morel — a hollow cone of pits, never gills.',
    );
    expect(find.condition, 'Pin');

    final back = InventoryItemModel.fromMap(find.toMap());
    expect(back.name, find.name);
    expect(back.category, 'Photo');
    expect(back.condition, 'Pin');
    expect(back.isFavorite, isFalse);
  });

  test('copyWith bumps reps without losing the rest', () {
    final find = InventoryItemModel(containerId: 1, name: 'x', category: 'Sketch');
    final drilled = find.copyWith(quantity: find.quantity + 1, condition: 'Named');
    expect(drilled.quantity, find.quantity + 1);
    expect(drilled.condition, 'Named');
    expect(drilled.name, 'x');
  });

  test('preferences default to the patch prefix', () {
    final prefs = UserPreferences();
    expect(prefs.defaultBoxPrefix, 'SPR');
    expect(prefs.capacityUnit, 'finds');
    expect(prefs.showOnboarding, isTrue);
    expect(UserPreferences.fromMap(prefs.toMap()).theme, 'system');
  });
}
