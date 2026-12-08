import 'dart:ui';

import 'package:equatable/equatable.dart';
import 'package:maps_embedder/src/models/map_point/map_point.dart';

class GenericPolyline extends Equatable {
  final List<MapPoint> points;
  final String? polylineId;
  final int? width;
  final Color? color;

  const GenericPolyline({
    required this.points,
    this.polylineId,
    this.width,
    this.color,
  });

  @override
  List<Object?> get props => [points, polylineId];
}
