import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:maps_embedder/maps_embedder.dart';
import 'package:maps_embedder/src/models/map_point/map_point.dart';
part 'nearby_places.g.dart';

@JsonSerializable()
class NearbyPlacesResponse extends Equatable {
  @JsonKey(name: 'places')
  final List<NearbyPlaces>? places;

  const NearbyPlacesResponse({
    this.places
  });

  factory NearbyPlacesResponse.fromJson(json) => _$NearbyPlacesResponseFromJson(json);

  Map<String, dynamic> toJson() => _$NearbyPlacesResponseToJson(this);

  @override
  List<Object?> get props => <Object?>[places];
}

@JsonSerializable()
class NearbyPlaces extends Equatable{
  @JsonKey(name: 'types')
  final List<String>? types;
  @JsonKey(name: 'location')
  final MapPoint? location;
  @JsonKey(name: 'name')
  final String? name;
  @JsonKey(name: 'primaryType', fromJson: _fromApiType, toJson: _toApiType)
  final NearbyPlaceType? primaryType;
  @JsonKey(name: 'displayName')
  final DisplayName? displayName;

  const NearbyPlaces({
    this.types,
    this.location,
    this.name,
    this.primaryType,
    this.displayName,
  });

  static NearbyPlaceType? _fromApiType(String? type) => type?.fromApiType(type);
  static String? _toApiType(NearbyPlaceType? type) => type?.value;

  factory NearbyPlaces.fromJson(json) => _$NearbyPlacesFromJson(json);

  Map<String, dynamic> toJson() => _$NearbyPlacesToJson(this);

  @override
  List<Object?> get props => <Object?>[types, location, name, primaryType, displayName];
}

@JsonSerializable()
class DisplayName extends Equatable{
  @JsonKey(name: 'text')
  final String? text;
  @JsonKey(name: 'languageCode')
  final String? languageCode;

  const DisplayName({
    this.languageCode,
    this.text
  });

  factory DisplayName.fromJson(json) => _$DisplayNameFromJson(json);

  Map<String, dynamic> toJson() => _$DisplayNameToJson(this);

  @override
  List<Object?> get props => <Object?>[languageCode, text];
}
