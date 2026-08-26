import 'package:flutter_test/flutter_test.dart';
import 'package:user_screen/src/models/container_model.dart';
import 'package:user_screen/src/models/inventory_item_model.dart';
import 'package:user_screen/src/models/user_preferences.dart';

void main() {
  test('rack survives a map round trip', () {
    final rack = ContainerModel(
      id: 3,
      name: 'Shop regulars',
      code: 'CDR-01',
      room: 'Joints',
      shelf: 'Joint',
      capacity: 8,
    );
    final back = ContainerModel.fromMap(rack.toMap());
    expect(back.name, rack.name);
    expect(back.code, rack.code);
    expect(back.room, rack.room);
    expect(back.capacity, 8);
  });

  test('mark defaults to Rough and survives a map round trip', () {
    final mark = InventoryItemModel(
      id: 9,
      containerId: 3,
      name: 'Two tails locking like fingers',
      category: 'Image',
      notes: 'Dovetail — interlocking pins that resist pull.',
    );
    expect(mark.condition, 'Rough');

    final back = InventoryItemModel.fromMap(mark.toMap());
    expect(back.name, mark.name);
    expect(back.category, 'Image');
    expect(back.condition, 'Rough');
    expect(back.isFavorite, isFalse);
  });

  test('copyWith bumps reps without losing the rest', () {
    final mark = InventoryItemModel(containerId: 1, name: 'x', category: 'Sketch');
    final drilled = mark.copyWith(quantity: mark.quantity + 1, condition: 'True');
    expect(drilled.quantity, mark.quantity + 1);
    expect(drilled.condition, 'True');
    expect(drilled.name, 'x');
  });

  test('preferences default to the rack prefix', () {
    final prefs = UserPreferences();
    expect(prefs.defaultBoxPrefix, 'CDR');
    expect(prefs.capacityUnit, 'marks');
    expect(prefs.showOnboarding, isTrue);
    expect(UserPreferences.fromMap(prefs.toMap()).theme, 'system');
  });
}
