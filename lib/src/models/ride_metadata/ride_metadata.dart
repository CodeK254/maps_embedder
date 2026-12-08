import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:maps_embedder/maps_embedder.dart';
part 'ride_metadata.g.dart';

@JsonSerializable()
class RideMetadata extends Equatable {
  @JsonKey(name: 'map_id')
  final String? mapId;
  @JsonKey(name: 'rider_location')
  final MapPoint? riderLocation;
  @JsonKey(name: 'pickup_location')
  final MapPoint? pickupLocation;
  @JsonKey(name: 'dropoff_location')
  final MapPoint? dropoffLocation;
  @JsonKey(name: 'driver_to_pickup_route')
  final List<MapPoint>? driverToPickupRoute;
  @JsonKey(name: 'pickup_to_dropoff_route')
  final List<MapPoint>? pickupToDropoffRoute;
  @JsonKey(name: 'payment_option')
  final String? paymentMethod;

  const RideMetadata({
    this.mapId,
    this.riderLocation,
    this.pickupLocation,
    this.dropoffLocation,
    this.driverToPickupRoute,
    this.pickupToDropoffRoute,
    this.paymentMethod,
  }); 

  factory RideMetadata.fromJson(Map<String, dynamic> json) => _$RideMetadataFromJson(json);

  Map<String, dynamic> toJson() => _$RideMetadataToJson(this);

  @override
  List<Object?> get props => [mapId];
}
