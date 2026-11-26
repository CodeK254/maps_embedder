import 'package:equatable/equatable.dart';

class GenericMapPosition extends Equatable {
  final double latitude;
  final double longitude;
  final double zoom;
  final double? tilt;
  final double bearing;

  const GenericMapPosition({
    required this.latitude,
    required this.longitude,
    required this.zoom,
    this.tilt = 0,
    required this.bearing,
  });

  @override
  List<Object?> get props => [latitude, longitude, zoom, bearing, tilt];
}
