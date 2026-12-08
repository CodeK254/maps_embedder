// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'ride_metadata.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RideMetadata _$RideMetadataFromJson(Map<String, dynamic> json) => RideMetadata(
      mapId: json['map_id'] as String?,
      pickupLocation: json['pickup_location'] == null
          ? null
          : MapPoint.fromJson(json['pickup_location']),
      dropoffLocation: json['dropoff_location'] == null
          ? null
          : MapPoint.fromJson(json['dropoff_location']),
      driverToPickupRoute: (json['driver_to_pickup_route'] as List<dynamic>?)
          ?.map(MapPoint.fromJson)
          .toList(),
      pickupToDropoffRoute: (json['pickup_to_dropoff_route'] as List<dynamic>?)
          ?.map(MapPoint.fromJson)
          .toList(),
    );

Map<String, dynamic> _$RideMetadataToJson(RideMetadata instance) =>
    <String, dynamic>{
      'map_id': instance.mapId,
      'pickup_location': instance.pickupLocation,
      'dropoff_location': instance.dropoffLocation,
      'driver_to_pickup_route': instance.driverToPickupRoute,
      'pickup_to_dropoff_route': instance.pickupToDropoffRoute,
    };
