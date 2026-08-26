import 'package:flutter_test/flutter_test.dart';
import 'package:user_screen/src/models/container_model.dart';
import 'package:user_screen/src/models/inventory_item_model.dart';
import 'package:user_screen/src/models/user_preferences.dart';

void main() {
  test('galley survives a map round trip', () {
    final galley = ContainerModel(
      id: 3,
      name: 'Shop regulars',
      code: 'QPN-01',
      room: 'Type',
      shelf: 'Compose',
      capacity: 8,
    );
    final back = ContainerModel.fromMap(galley.toMap());
    expect(back.name, galley.name);
    expect(back.code, galley.code);
    expect(back.room, galley.room);
    expect(back.capacity, 8);
  });

  test('sort defaults to Fresh and survives a map round trip', () {
    final sort = InventoryItemModel(
      id: 9,
      containerId: 3,
      name: 'The square of metal that is one em wide',
      category: 'Plate',
      notes: 'Em-quad — a cube of type, as wide as it is high.',
    );
    expect(sort.condition, 'Fresh');

    final back = InventoryItemModel.fromMap(sort.toMap());
    expect(back.name, sort.name);
    expect(back.category, 'Plate');
    expect(back.condition, 'Fresh');
    expect(back.isFavorite, isFalse);
  });

  test('copyWith bumps reps without losing the rest', () {
    final sort = InventoryItemModel(containerId: 1, name: 'x', category: 'Cut');
    final drilled = sort.copyWith(quantity: sort.quantity + 1, condition: 'Printed');
    expect(drilled.quantity, sort.quantity + 1);
    expect(drilled.condition, 'Printed');
    expect(drilled.name, 'x');
  });

  test('preferences default to the galley prefix', () {
    final prefs = UserPreferences();
    expect(prefs.defaultBoxPrefix, 'QPN');
    expect(prefs.capacityUnit, 'sorts');
    expect(prefs.showOnboarding, isTrue);
    expect(UserPreferences.fromMap(prefs.toMap()).theme, 'system');
  });
}
