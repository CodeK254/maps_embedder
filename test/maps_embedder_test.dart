import 'package:maps_embedder/maps_embedder.dart';
import 'package:test/test.dart';

void main() {
  group('NearbyPlaceCategory', () {
    test('maps each quick-select category to focused primary types', () {
      expect(NearbyPlaceCategory.transit.includedPrimaryTypes, [
        'airport',
        'international_airport',
        'bus_station',
        'train_station',
        'transit_station',
      ]);
      expect(NearbyPlaceCategory.foodAndDrinks.includedPrimaryTypes, [
        'restaurant',
        'cafe',
        'coffee_shop',
        'fast_food_restaurant',
        'bar',
      ]);
      expect(NearbyPlaceCategory.shopping.includedPrimaryTypes, [
        'shopping_mall',
        'supermarket',
        'grocery_store',
        'market',
      ]);
      expect(NearbyPlaceCategory.health.includedPrimaryTypes, [
        'hospital',
        'medical_center',
        'medical_clinic',
        'pharmacy',
      ]);
    });
  });

  group('A group of tests', () {
    final awesome = Awesome();

    setUp(() {
      // Additional setup goes here.
    });

    test('First Test', () {
      expect(awesome.isAwesome, isTrue);
    });
  });
}
