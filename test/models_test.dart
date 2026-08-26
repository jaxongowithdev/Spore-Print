import 'package:flutter_test/flutter_test.dart';
import 'package:user_screen/src/models/container_model.dart';
import 'package:user_screen/src/models/inventory_item_model.dart';
import 'package:user_screen/src/models/user_preferences.dart';

void main() {
  test('sheet survives a map round trip', () {
    final sheet = ContainerModel(
      id: 3,
      name: 'Capital regulars',
      code: 'BRA-01',
      room: 'Cities',
      shelf: 'Ink',
      capacity: 8,
    );
    final back = ContainerModel.fromMap(sheet.toMap());
    expect(back.name, sheet.name);
    expect(back.code, sheet.code);
    expect(back.room, sheet.room);
    expect(back.capacity, 8);
  });

  test('pin defaults to Fog and survives a map round trip', () {
    final pin = InventoryItemModel(
      id: 9,
      containerId: 3,
      name: 'Clock tower over a horseshoe of river',
      category: 'Image',
      notes: 'Prague — a clock drowning slowly in a horseshoe of water.',
    );
    expect(pin.condition, 'Fog');

    final back = InventoryItemModel.fromMap(pin.toMap());
    expect(back.name, pin.name);
    expect(back.category, 'Image');
    expect(back.condition, 'Fog');
    expect(back.isFavorite, isFalse);
  });

  test('copyWith bumps reps without losing the rest', () {
    final pin = InventoryItemModel(containerId: 1, name: 'x', category: 'Sketch');
    final drilled = pin.copyWith(quantity: pin.quantity + 1, condition: 'Survey');
    expect(drilled.quantity, pin.quantity + 1);
    expect(drilled.condition, 'Survey');
    expect(drilled.name, 'x');
  });

  test('preferences default to the sheet prefix', () {
    final prefs = UserPreferences();
    expect(prefs.defaultBoxPrefix, 'BRA');
    expect(prefs.capacityUnit, 'pins');
    expect(prefs.showOnboarding, isTrue);
    expect(UserPreferences.fromMap(prefs.toMap()).theme, 'system');
  });
}
