// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'nearby_places.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NearbyPlacesResponse _$NearbyPlacesResponseFromJson(
        Map<String, dynamic> json) =>
    NearbyPlacesResponse(
      places: (json['places'] as List<dynamic>?)
          ?.map(NearbyPlaces.fromJson)
          .toList(),
    );

Map<String, dynamic> _$NearbyPlacesResponseToJson(
        NearbyPlacesResponse instance) =>
    <String, dynamic>{
      'places': instance.places,
    };

NearbyPlaces _$NearbyPlacesFromJson(Map<String, dynamic> json) => NearbyPlaces(
      types:
          (json['types'] as List<dynamic>?)?.map((e) => e as String).toList(),
      location:
          json['location'] == null ? null : MapPoint.fromJson(json['location']),
      name: json['name'] as String?,
      primaryType: NearbyPlaces._fromApiType(json['primaryType'] as String?),
      displayName: json['displayName'] == null
          ? null
          : DisplayName.fromJson(json['displayName']),
    );

Map<String, dynamic> _$NearbyPlacesToJson(NearbyPlaces instance) =>
    <String, dynamic>{
      'types': instance.types,
      'location': instance.location,
      'name': instance.name,
      'primaryType': NearbyPlaces._toApiType(instance.primaryType),
      'displayName': instance.displayName,
    };

DisplayName _$DisplayNameFromJson(Map<String, dynamic> json) => DisplayName(
      languageCode: json['languageCode'] as String?,
      text: json['text'] as String?,
    );

Map<String, dynamic> _$DisplayNameToJson(DisplayName instance) =>
    <String, dynamic>{
      'text': instance.text,
      'languageCode': instance.languageCode,
    };
