import 'package:maps_embedder/maps_embedder.dart';

abstract class MapRepository {
  Future<List<NearbyPlaces>?>loadNearbyPlaces({
    required MapPoint location,
    required double radius,
    required String apiKey,
    required NearbyPlaceCategory category,
  });
}