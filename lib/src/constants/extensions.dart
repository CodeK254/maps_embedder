import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:maps_embedder/maps_embedder.dart';
import 'package:latlong2/latlong.dart' as latlong;

extension LatLngExtension on LatLng {
  double get latitude => this.latitude;
  double get longitude => this.longitude;

  GenericMapPosition toGenericMapPosition(double zoom, double bearing) {
    return GenericMapPosition(
      latitude: this.latitude,
      longitude: this.longitude,
      zoom: zoom,
      bearing: bearing,
    );
  }

  LatLng toLatLng() {
    return LatLng(latitude, longitude);
  }

  latlong.LatLng get toFlutterLatLng {
    return latlong.LatLng(latitude, longitude);
  }
}

extension MapPointToLatLng on MapPoint {
  latlong.LatLng toLatLng() {
    return latlong.LatLng(latitude, longitude);
  }

  latlong.LatLng get target => latlong.LatLng(latitude, longitude);
}

extension GoogleLatLngExtension on latlong.LatLng{
  LatLng toLatLng() {
    return LatLng(latitude, longitude);
  }
}

extension StringExtension on String {
  SelectedMapType get selectedMapType {
    switch (toLowerCase()) {
      case 'google_maps':
        return SelectedMapType.google;
      case 'open_street_maps':
        return SelectedMapType.openStreetMap;
      default:
        return SelectedMapType.google;
    }
  }
}

extension GenericMapPositionToLatLng on GenericMapPosition {
  latlong.LatLng toLatLng() {
    return latlong.LatLng(latitude, longitude);
  }

  latlong.LatLng get target => latlong.LatLng(latitude, longitude);
}

extension MapTypeExtension on GenericMapType {
  MapType get toMapType {
    switch (this) {
      case GenericMapType.normal:
        return MapType.normal;
      case GenericMapType.satellite:
        return MapType.satellite;
      case GenericMapType.terrain:
        return MapType.terrain;
      case GenericMapType.hybrid:
        return MapType.hybrid;
    }
  }
}

extension GenericMapPositionExtension on GenericMapPosition {
  CameraPosition get cameraPosition {
    return CameraPosition(
      target: LatLng(latitude, longitude),
      zoom: zoom,
      tilt: tilt ?? 0,
      bearing: bearing,
    );
  }

  latlong.LatLng get latLng => latlong.LatLng(latitude, longitude);
}