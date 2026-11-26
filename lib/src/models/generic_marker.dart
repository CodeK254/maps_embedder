import 'package:equatable/equatable.dart';
import 'package:flutter/widgets.dart';

class GenericMarker extends Equatable {
  final double latitude;
  final double longitude;
  final GenericMarkerIcon? markerIcon; // Optional icon for the marker
  final String? markerId; // Optional unique identifier for the marker

  const GenericMarker({
    required this.latitude,
    required this.longitude,
    this.markerIcon,
    this.markerId,
  });

  @override
  List<Object?> get props => [latitude, longitude, markerIcon, markerId];
}

class GenericMarkerIcon extends Equatable {
  final Widget icon;
  final String? assetName; // Optional unique identifier for the marker icon
  final String? asset; // Optional unique identifier for the marker icon

  const GenericMarkerIcon({required this.icon, this.assetName, this.asset});

  @override
  List<Object?> get props => [icon, assetName, asset];
}