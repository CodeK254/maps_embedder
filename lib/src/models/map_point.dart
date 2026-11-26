import 'package:equatable/equatable.dart';

class MapPoint extends Equatable {
  final double latitude;
  final double longitude;

  MapPoint({required this.latitude, required this.longitude});

  @override
  List<Object?> get props => [latitude, longitude];
}