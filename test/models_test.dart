import 'package:flutter_test/flutter_test.dart';
import 'package:user_screen/src/models/container_model.dart';
import 'package:user_screen/src/models/inventory_item_model.dart';
import 'package:user_screen/src/models/user_preferences.dart';

void main() {
  test('hive survives a map round trip', () {
    final hive = ContainerModel(
      id: 3,
      name: 'Yard regulars',
      code: 'HVC-01',
      room: 'Bees',
      shelf: 'Brood',
      capacity: 8,
    );
    final back = ContainerModel.fromMap(hive.toMap());
    expect(back.name, hive.name);
    expect(back.code, hive.code);
    expect(back.room, hive.room);
    expect(back.capacity, 8);
  });

  test('cell defaults to Drawn and survives a map round trip', () {
    final cell = InventoryItemModel(
      id: 9,
      containerId: 3,
      name: 'Six-sided rooms packed edge to edge',
      category: 'Image',
      notes: 'Comb — a city of wax rooms sharing walls.',
    );
    expect(cell.condition, 'Drawn');

    final back = InventoryItemModel.fromMap(cell.toMap());
    expect(back.name, cell.name);
    expect(back.category, 'Image');
    expect(back.condition, 'Drawn');
    expect(back.isFavorite, isFalse);
  });

  test('copyWith bumps reps without losing the rest', () {
    final cell = InventoryItemModel(containerId: 1, name: 'x', category: 'Sketch');
    final drilled = cell.copyWith(quantity: cell.quantity + 1, condition: 'Cured');
    expect(drilled.quantity, cell.quantity + 1);
    expect(drilled.condition, 'Cured');
    expect(drilled.name, 'x');
  });

  test('preferences default to the hive prefix', () {
    final prefs = UserPreferences();
    expect(prefs.defaultBoxPrefix, 'HVC');
    expect(prefs.capacityUnit, 'cells');
    expect(prefs.showOnboarding, isTrue);
    expect(UserPreferences.fromMap(prefs.toMap()).theme, 'system');
  });
}
