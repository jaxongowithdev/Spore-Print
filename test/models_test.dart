import 'package:flutter_test/flutter_test.dart';
import 'package:user_screen/src/models/container_model.dart';
import 'package:user_screen/src/models/inventory_item_model.dart';
import 'package:user_screen/src/models/user_preferences.dart';

void main() {
  test('tray survives a map round trip', () {
    final tray = ContainerModel(
      id: 3,
      name: 'Camera regulars',
      code: 'LMN-01',
      room: 'Cameras',
      shelf: 'Shoot',
      capacity: 8,
    );
    final back = ContainerModel.fromMap(tray.toMap());
    expect(back.name, tray.name);
    expect(back.code, tray.code);
    expect(back.room, tray.room);
    expect(back.capacity, 8);
  });

  test('frame defaults to Latent and survives a map round trip', () {
    final frame = InventoryItemModel(
      id: 9,
      containerId: 3,
      name: 'A box that clicks then waits',
      category: 'Image',
      notes: 'Shutter — a blink that lasts 1/125 of a second.',
    );
    expect(frame.condition, 'Latent');

    final back = InventoryItemModel.fromMap(frame.toMap());
    expect(back.name, frame.name);
    expect(back.category, 'Image');
    expect(back.condition, 'Latent');
    expect(back.isFavorite, isFalse);
  });

  test('copyWith bumps reps without losing the rest', () {
    final frame = InventoryItemModel(containerId: 1, name: 'x', category: 'Sketch');
    final drilled = frame.copyWith(quantity: frame.quantity + 1, condition: 'Print');
    expect(drilled.quantity, frame.quantity + 1);
    expect(drilled.condition, 'Print');
    expect(drilled.name, 'x');
  });

  test('preferences default to the tray prefix', () {
    final prefs = UserPreferences();
    expect(prefs.defaultBoxPrefix, 'LMN');
    expect(prefs.capacityUnit, 'frames');
    expect(prefs.showOnboarding, isTrue);
    expect(UserPreferences.fromMap(prefs.toMap()).theme, 'system');
  });
}
