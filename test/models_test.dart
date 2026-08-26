import 'package:flutter_test/flutter_test.dart';
import 'package:user_screen/src/models/container_model.dart';
import 'package:user_screen/src/models/inventory_item_model.dart';
import 'package:user_screen/src/models/user_preferences.dart';

void main() {
  test('kiln survives a map round trip', () {
    final kiln = ContainerModel(
      id: 3,
      name: 'Studio regulars',
      code: 'KLN-01',
      room: 'Form',
      shelf: 'Throw',
      capacity: 8,
    );
    final back = ContainerModel.fromMap(kiln.toMap());
    expect(back.name, kiln.name);
    expect(back.code, kiln.code);
    expect(back.room, kiln.room);
    expect(back.capacity, 8);
  });

  test('ware defaults to Leather and survives a map round trip', () {
    final ware = InventoryItemModel(
      id: 9,
      containerId: 3,
      name: 'A wall that goes straight up from the wheel',
      category: 'Image',
      notes: 'Cylinder — a chimney of clay, even thickness all the way.',
    );
    expect(ware.condition, 'Leather');

    final back = InventoryItemModel.fromMap(ware.toMap());
    expect(back.name, ware.name);
    expect(back.category, 'Image');
    expect(back.condition, 'Leather');
    expect(back.isFavorite, isFalse);
  });

  test('copyWith bumps reps without losing the rest', () {
    final ware = InventoryItemModel(containerId: 1, name: 'x', category: 'Sketch');
    final drilled = ware.copyWith(quantity: ware.quantity + 1, condition: 'Gloss');
    expect(drilled.quantity, ware.quantity + 1);
    expect(drilled.condition, 'Gloss');
    expect(drilled.name, 'x');
  });

  test('preferences default to the kiln prefix', () {
    final prefs = UserPreferences();
    expect(prefs.defaultBoxPrefix, 'KLN');
    expect(prefs.capacityUnit, 'wares');
    expect(prefs.showOnboarding, isTrue);
    expect(UserPreferences.fromMap(prefs.toMap()).theme, 'system');
  });
}
