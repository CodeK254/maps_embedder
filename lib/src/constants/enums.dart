enum GenericMapType {
  normal,
  satellite,
  terrain,
  hybrid,
}

enum SelectedMapType {
  google,
  openStreetMap,
}

enum NearbyPlaceCategory {
  all,
  transit,
  foodAndDrinks,
  shopping,
  health;

  List<String> get includedPrimaryTypes {
    switch (this) {
      case NearbyPlaceCategory.transit:
        return [
          'airport',
          'international_airport',
          'bus_station',
          'train_station',
          'transit_station',
        ];
      case NearbyPlaceCategory.foodAndDrinks:
        return [
          'restaurant',
          'cafe',
          'coffee_shop',
          'fast_food_restaurant',
          'bar',
        ];
      case NearbyPlaceCategory.shopping:
        return [
          'shopping_mall',
          'supermarket',
          'grocery_store',
          'market',
        ];
      case NearbyPlaceCategory.health:
        return [
          'hospital',
          'medical_center',
          'medical_clinic',
          'pharmacy',
        ];
      default:
        return [
          'airport',
          'international_airport',
          'bus_station',
          'train_station',
          'transit_station',
          'restaurant',
          'cafe',
          'coffee_shop',
          'fast_food_restaurant',
          'bar',
          'shopping_mall',
          'supermarket',
          'grocery_store',
          'market',
          'hospital',
          'medical_center',
          'medical_clinic',
          'pharmacy',
          'hospital',
          'pharmacy',
        ];
    }
  }
}

enum NearbyPlaceType {
  airport('airport'),
  internationalAirport('international_airport'),
  busStation('bus_station'),
  trainStation('train_station'),
  transitStation('transit_station'),
  restaurant('restaurant'),
  cafe('cafe'),
  coffeeShop('coffee_shop'),
  fastFoodRestaurant('fast_food_restaurant'),
  bar('bar'),
  shoppingMall('shopping_mall'),
  supermarket('supermarket'),
  groceryStore('grocery_store'),
  market('market'),
  hospital('hospital'),
  medicalCenter('medical_center'),
  medicalClinic('medical_clinic'),
  pharmacy('pharmacy');

  final String value;
  const NearbyPlaceType(this.value);
}
