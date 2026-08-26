import 'package:flutter_test/flutter_test.dart';
import 'package:user_screen/src/models/container_model.dart';
import 'package:user_screen/src/models/inventory_item_model.dart';
import 'package:user_screen/src/models/user_preferences.dart';

void main() {
  test('pool survives a map round trip', () {
    final pool = ContainerModel(
      id: 3,
      name: 'Tidepool regulars',
      code: 'KLP-01',
      room: 'Tidepools',
      shelf: 'Flood',
      capacity: 8,
    );
    final back = ContainerModel.fromMap(pool.toMap());
    expect(back.name, pool.name);
    expect(back.code, pool.code);
    expect(back.room, pool.room);
    expect(back.capacity, 8);
  });

  test('spec defaults to Drift and survives a map round trip', () {
    final spec = InventoryItemModel(
      id: 9,
      containerId: 3,
      name: 'Sticky green blobs that close when poked',
      category: 'Image',
      notes: 'Anemone — a jam doughnut glued to the rock.',
    );
    expect(spec.condition, 'Drift');

    final back = InventoryItemModel.fromMap(spec.toMap());
    expect(back.name, spec.name);
    expect(back.category, 'Image');
    expect(back.condition, 'Drift');
    expect(back.isFavorite, isFalse);
  });

  test('copyWith bumps reps without losing the rest', () {
    final spec = InventoryItemModel(containerId: 1, name: 'x', category: 'Sketch');
    final drilled = spec.copyWith(quantity: spec.quantity + 1, condition: 'Root');
    expect(drilled.quantity, spec.quantity + 1);
    expect(drilled.condition, 'Root');
    expect(drilled.name, 'x');
  });

  test('preferences default to the pool prefix', () {
    final prefs = UserPreferences();
    expect(prefs.defaultBoxPrefix, 'KLP');
    expect(prefs.capacityUnit, 'specs');
    expect(prefs.showOnboarding, isTrue);
    expect(UserPreferences.fromMap(prefs.toMap()).theme, 'system');
  });
}
