import 'package:flutter_test/flutter_test.dart';
import 'package:user_screen/src/models/container_model.dart';
import 'package:user_screen/src/models/inventory_item_model.dart';
import 'package:user_screen/src/models/user_preferences.dart';

void main() {
  test('batch survives a map round trip', () {
    final batch = ContainerModel(
      id: 3,
      name: 'Country loaf basics',
      code: 'BCH-01',
      room: 'Lean',
      shelf: 'Bulk',
      capacity: 8,
    );
    final back = ContainerModel.fromMap(batch.toMap());
    expect(back.name, batch.name);
    expect(back.code, batch.code);
    expect(back.room, batch.room);
    expect(back.capacity, 8);
  });

  test('card defaults to Mix and survives a map round trip', () {
    final card = InventoryItemModel(
      id: 9,
      containerId: 3,
      name: 'Typical hydration for a country loaf',
      category: 'Ratio',
      notes: 'Seventy-five — a jam jar three-quarters full.',
    );
    expect(card.condition, 'Mix');

    final back = InventoryItemModel.fromMap(card.toMap());
    expect(back.name, card.name);
    expect(back.category, 'Ratio');
    expect(back.condition, 'Mix');
    expect(back.isFavorite, isFalse);
  });

  test('copyWith bumps reps without losing the rest', () {
    final card = InventoryItemModel(containerId: 1, name: 'x', category: 'Ratio');
    final drilled = card.copyWith(quantity: card.quantity + 1, condition: 'Crumb');
    expect(drilled.quantity, card.quantity + 1);
    expect(drilled.condition, 'Crumb');
    expect(drilled.name, 'x');
  });

  test('preferences default to the batch prefix', () {
    final prefs = UserPreferences();
    expect(prefs.defaultBoxPrefix, 'BCH');
    expect(prefs.capacityUnit, 'cards');
    expect(prefs.showOnboarding, isTrue);
    expect(UserPreferences.fromMap(prefs.toMap()).theme, 'system');
  });
}
