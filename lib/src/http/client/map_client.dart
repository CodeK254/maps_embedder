import 'dart:convert';
import 'dart:developer';

import 'package:maps_embedder/src/constants/enums.dart';
import 'package:maps_embedder/src/http/repository/map_repository.dart';
import 'package:http/http.dart' as http;
import 'package:maps_embedder/src/models/map_point/map_point.dart';
import 'package:maps_embedder/src/models/nearby_places/nearby_places.dart';
import 'package:maps_embedder/src/services/map_services.dart';

class GoogleMapClient extends MapRepository{
  @override
  Future<List<NearbyPlaces>?> loadNearbyPlaces({
    required MapPoint location,
    required double radius,
    required String apiKey,
    required NearbyPlaceCategory category,
  }) async {
    try{
      Map<String, String> headers = await MapServices.getHeaders().then(
        (headers) => headers.map(
          (key, value) => MapEntry(key, value.toString())
        )
      );
      headers.addAll({
        'Content-Type': 'application/json',
        'X-Goog-Api-Key': apiKey,
        'X-Goog-FieldMask': 'places.displayName,places.location,places.primaryType,places.types',
      });
      http.Response response = await http.post(
        Uri.parse('https://places.googleapis.com/v1/places:searchNearby'),
        headers: headers,
        body: jsonEncode({
          "includedPrimaryTypes": category.includedPrimaryTypes,
          "maxResultCount": 20,
          "locationRestriction": {
            "circle": {
              "center": {
                "latitude": location.latitude,
                "longitude": location.longitude
              },
              "radius": radius
            }
          }
        }),
      );
      log('Nearby places response: ${response.body}');

      Map<String, dynamic> body = Map<String, dynamic>.from(jsonDecode(response.body));
      NearbyPlacesResponse result = NearbyPlacesResponse.fromJson(body);

      return result.places;
    } catch(e, stackTrace) {
      log('Error loading nearby places: $e - $stackTrace');
      return null;
    }
  }
}
