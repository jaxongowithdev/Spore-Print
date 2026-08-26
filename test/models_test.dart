import 'package:flutter_test/flutter_test.dart';
import 'package:user_screen/src/models/container_model.dart';
import 'package:user_screen/src/models/inventory_item_model.dart';
import 'package:user_screen/src/models/user_preferences.dart';

void main() {
  test('net survives a map round trip', () {
    final net = ContainerModel(
      id: 3,
      name: 'Shack regulars',
      code: 'SKP-01',
      room: 'CW',
      shelf: 'Tune',
      capacity: 8,
    );
    final back = ContainerModel.fromMap(net.toMap());
    expect(back.name, net.name);
    expect(back.code, net.code);
    expect(back.room, net.room);
    expect(back.capacity, 8);
  });

  test('call defaults to Hash and survives a map round trip', () {
    final call = InventoryItemModel(
      id: 9,
      containerId: 3,
      name: 'Three long tones that mean the letter O',
      category: 'Sound',
      notes: 'O — dah dah dah, a long open mouth.',
    );
    expect(call.condition, 'Hash');

    final back = InventoryItemModel.fromMap(call.toMap());
    expect(back.name, call.name);
    expect(back.category, 'Sound');
    expect(back.condition, 'Hash');
    expect(back.isFavorite, isFalse);
  });

  test('copyWith bumps reps without losing the rest', () {
    final call = InventoryItemModel(containerId: 1, name: 'x', category: 'Sketch');
    final drilled = call.copyWith(quantity: call.quantity + 1, condition: 'Solid');
    expect(drilled.quantity, call.quantity + 1);
    expect(drilled.condition, 'Solid');
    expect(drilled.name, 'x');
  });

  test('preferences default to the net prefix', () {
    final prefs = UserPreferences();
    expect(prefs.defaultBoxPrefix, 'SKP');
    expect(prefs.capacityUnit, 'calls');
    expect(prefs.showOnboarding, isTrue);
    expect(UserPreferences.fromMap(prefs.toMap()).theme, 'system');
  });
}
