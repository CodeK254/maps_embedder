import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:maps_embedder/maps_embedder.dart';
import 'package:latlong2/latlong.dart' as latlong;
import "dart:developer";

extension LatLngExtension on LatLng {
  double get latitude => this.latitude;
  double get longitude => this.longitude;

  GenericMapPosition toGenericMapPosition(double zoom, double bearing) {
    return GenericMapPosition(
      latitude: this.latitude,
      longitude: this.longitude,
      zoom: zoom,
      bearing: bearing,
    );
  }

  LatLng toLatLng() {
    return LatLng(latitude, longitude);
  }

  latlong.LatLng get toFlutterLatLng {
    return latlong.LatLng(latitude, longitude);
  }
}

extension MapPointToLatLng on MapPoint {
  latlong.LatLng toLatLng() {
    return latlong.LatLng(latitude, longitude);
  }

  LatLng toGoogleLatLng() {
    return LatLng(latitude, longitude);
  }

  latlong.LatLng get target => latlong.LatLng(latitude, longitude);
}

extension GoogleLatLngExtension on latlong.LatLng{
  LatLng toLatLng() {
    return LatLng(latitude, longitude);
  }
}

extension StringExtension on String {
  SelectedMapType get selectedMapType {
    log("StringExtension: $this");
    switch (toLowerCase()) {
      case 'google_maps':
        return SelectedMapType.google;
      case 'open_street_maps':
        return SelectedMapType.openStreetMap;
      default:
        return SelectedMapType.google;
    }
  }

  NearbyPlaceType? fromApiType(String type) {
    for (final place in NearbyPlaceType.values) {
      if (place.value == type) {
        return place;
      }
    }

    return null;
  }
}

extension GenericMapPositionToLatLng on GenericMapPosition {
  latlong.LatLng toLatLng() {
    return latlong.LatLng(latitude, longitude);
  }

  latlong.LatLng get target => latlong.LatLng(latitude, longitude);
}

extension MapTypeExtension on GenericMapType {
  MapType get toMapType {
    switch (this) {
      case GenericMapType.normal:
        return MapType.normal;
      case GenericMapType.satellite:
        return MapType.satellite;
      case GenericMapType.terrain:
        return MapType.terrain;
      case GenericMapType.hybrid:
        return MapType.hybrid;
    }
  }
}

extension GenericMapPositionExtension on GenericMapPosition {
  CameraPosition get cameraPosition {
    return CameraPosition(
      target: LatLng(latitude, longitude),
      zoom: zoom,
      tilt: tilt ?? 0,
      bearing: bearing,
    );
  }

  latlong.LatLng get latLng => latlong.LatLng(latitude, longitude);
}

extension NearbyPlaceTypeExtension on NearbyPlaceType {
  NearbyPlaceCategory get placeCategory {
    switch (this) {
      case NearbyPlaceType.airport:
        return NearbyPlaceCategory.transit;
      case NearbyPlaceType.internationalAirport:
        return NearbyPlaceCategory.transit;
      case NearbyPlaceType.busStation:
        return NearbyPlaceCategory.transit;
      case NearbyPlaceType.trainStation:
        return NearbyPlaceCategory.transit;
      case NearbyPlaceType.transitStation:
        return NearbyPlaceCategory.transit;
      case NearbyPlaceType.restaurant:
        return NearbyPlaceCategory.foodAndDrinks;
      case NearbyPlaceType.cafe:
        return NearbyPlaceCategory.foodAndDrinks;
      case NearbyPlaceType.coffeeShop:
        return NearbyPlaceCategory.foodAndDrinks;
      case NearbyPlaceType.fastFoodRestaurant:
        return NearbyPlaceCategory.foodAndDrinks;
      case NearbyPlaceType.bar:
        return NearbyPlaceCategory.foodAndDrinks;
      case NearbyPlaceType.shoppingMall:
        return NearbyPlaceCategory.shopping;
      case NearbyPlaceType.supermarket:
        return NearbyPlaceCategory.shopping;
      case NearbyPlaceType.groceryStore:
        return NearbyPlaceCategory.shopping;
      case NearbyPlaceType.market:
        return NearbyPlaceCategory.shopping;
      case NearbyPlaceType.hospital:
        return NearbyPlaceCategory.health;
      case NearbyPlaceType.medicalCenter:
        return NearbyPlaceCategory.health;
      case NearbyPlaceType.medicalClinic:
        return NearbyPlaceCategory.health;
      case NearbyPlaceType.pharmacy:
        return NearbyPlaceCategory.health;
    }
  }
}
