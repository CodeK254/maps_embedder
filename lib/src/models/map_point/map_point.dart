import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
part 'map_point.g.dart';

@JsonSerializable()
class MapPoint extends Equatable {
  @JsonKey(name: 'latitude')
  final double latitude;
  @JsonKey(name: 'longitude')
  final double longitude;

  MapPoint({
    required this.latitude, 
    required this.longitude
  });

  factory MapPoint.fromJson(json) => _$MapPointFromJson(json);

  Map<String, dynamic> toJson() => _$MapPointToJson(this);

  @override
  List<Object?> get props => [latitude, longitude];
}