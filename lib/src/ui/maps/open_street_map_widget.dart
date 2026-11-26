import 'package:dio_cache_interceptor/dio_cache_interceptor.dart';
import 'package:dio_cache_interceptor_file_store/dio_cache_interceptor_file_store.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_map_cache/flutter_map_cache.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart' as gmflutter;
import 'package:latlong2/latlong.dart';
import 'package:maps_embedder/src/constants/enums.dart';
import 'package:maps_embedder/src/constants/extensions.dart';
import 'package:maps_embedder/src/models/generic_map_position.dart';
import 'package:maps_embedder/src/models/generic_marker.dart';
import 'package:maps_embedder/src/models/generic_polyline.dart';
import 'package:path_provider/path_provider.dart';

class GenericBodErMap extends StatefulWidget {
  final bool myLocationEnabled;
  final SelectedMapType selectedMapType;
  final bool myLocationButtonEnabled;
  final EdgeInsets? padding;
  final double? zoom;
  final double? tilt;
  final double? bearing;
  final Color? polylineColor;
  final Widget? markerIcon;
  final String? mapThemeURL;
  final GenericMapType? mapType;
  final GenericMapPosition? initialCameraPosition;
  final bool? rotateGesturesEnabled;
  final Set<GenericMarker> markers;
  final Set<GenericPolyline> polylines;
  final Future<void> Function(dynamic controller)? onMapCreated;
  final VoidCallback? onCameraIdle;
  final void Function(GenericMapPosition position) onCameraMove;

  const GenericBodErMap({
    super.key,
    required this.myLocationEnabled,
    required this.myLocationButtonEnabled,
    required this.selectedMapType,
    this.padding,
    this.zoom,
    this.tilt,
    this.bearing,
    this.mapType,
    this.polylineColor,
    this.markerIcon,
    this.mapThemeURL,
    this.initialCameraPosition,
    this.rotateGesturesEnabled,
    this.onMapCreated,
    this.onCameraIdle,
    required this.markers,
    required this.polylines,
    required this.onCameraMove,
  });

  @override
  State<GenericBodErMap> createState() {
    switch (selectedMapType) {
      case SelectedMapType.google:
        return _GoogleMapWidgetState();
      case SelectedMapType.openStreetMap:
        return _OpenStreetMapWidgetState();
    }
  }
}

class _GoogleMapWidgetState extends State<GenericBodErMap> {
  @override
  Widget build(BuildContext context) {
    return gmflutter.GoogleMap(
      // style: homepageViewModel.styleString,
      padding: EdgeInsets.only(top: 30),
      tiltGesturesEnabled: true,
      mapType: GenericMapType.normal.toMapType,
      initialCameraPosition: GenericMapPosition(
        latitude: widget.initialCameraPosition?.latitude ?? 0,
        longitude: widget.initialCameraPosition?.longitude ?? 0,
        zoom: widget.zoom ?? 10,
        tilt: widget.tilt ?? 10,
        bearing: widget.bearing ?? 0,
      ).cameraPosition,
      rotateGesturesEnabled: true,
      onCameraMove: (update) => widget.onCameraMove(GenericMapPosition(
        latitude: update.target.latitude,
        longitude: update.target.longitude,
        zoom: update.zoom,
        bearing: update.bearing,
      )),
      onCameraIdle: () => widget.onCameraIdle?.call(),
      markers: widget.markers.map((marker) {
        return gmflutter.Marker(
          markerId: gmflutter.MarkerId(
              marker.markerId ?? "${marker.latitude}-${marker.longitude}"),
          position: gmflutter.LatLng(marker.latitude, marker.longitude),
          icon: marker.markerIcon?.assetName != null
              ? gmflutter.AssetMapBitmap(marker.markerIcon?.assetName ?? '',
                  width: 40, height: 40)
              : gmflutter.BitmapDescriptor.defaultMarker,
          anchor: Offset(0.5, 0.5),
        );
      }).toSet(),
      polylines: (widget.polylines.isNotEmpty &&
              widget.polylines
                  .where((polyline) => polyline.points.isNotEmpty)
                  .isNotEmpty)
          ? widget.polylines.map((polyline) {
              return gmflutter.Polyline(
                polylineId: gmflutter.PolylineId(
                    "${polyline.points.first.latitude}-${polyline.points.first.longitude}"),
                points: polyline.points
                    .map((point) =>
                        gmflutter.LatLng(point.latitude, point.longitude))
                    .toList(),
                color: widget.polylineColor ?? Colors.blueAccent,
                width: 14,
                jointType: gmflutter.JointType.round,
                endCap: gmflutter.Cap.roundCap,
                startCap: gmflutter.Cap.roundCap,
                geodesic: true,
              );
            }).toSet()
          : <gmflutter.Polyline>{},
      onMapCreated: (gmflutter.GoogleMapController controller) =>
          widget.onMapCreated?.call(controller),
    ); // Placeholder for Google Map implementation
  }
}

class _OpenStreetMapWidgetState extends State<GenericBodErMap> {
  late final MapController _mapController;
  late final Future<TileProvider> _tileProviderFuture;

  @override
  void initState() {
    super.initState();
    _mapController = MapController();
    _tileProviderFuture = _createTileProvider();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<TileProvider>(
      future: _tileProviderFuture,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(
            child:
                Text('Unable to initialize map tile cache: ${snapshot.error}'),
          );
        }
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        return _buildMap(snapshot.requireData);
      },
    );
  }

  Future<TileProvider> _createTileProvider() async {
    final CacheStore store;
    if (kIsWeb) {
      store = MemCacheStore();
    } else {
      final cacheDirectory = await getTemporaryDirectory();
      store = FileCacheStore(
        '${cacheDirectory.path}/maps_embedder/open_street_map_tiles',
      );
    }

    return CachedTileProvider(
      store: store,
      maxStale: const Duration(days: 30),
    );
  }

  Widget _buildMap(TileProvider tileProvider) {
    return FlutterMap(
      mapController: _mapController,
      options: MapOptions(
        initialCenter: widget.initialCameraPosition?.latLng ?? LatLng(0, 0),
        initialZoom: widget.initialCameraPosition?.zoom ?? 10,
        initialRotation: widget.initialCameraPosition?.bearing ?? 0,
        onMapReady: () => widget.onMapCreated?.call(_mapController),
        // onCameraMove equivalent
        onPositionChanged: (position, hasGesture) =>
            widget.onCameraMove(GenericMapPosition(
          latitude: position.center.latitude,
          longitude: position.center.longitude,
          zoom: position.zoom,
          bearing: position.rotation,
        )),
      ),
      children: [
        // 1. Tile Layer (OpenStreetMap tiles)
        TileLayer(
          urlTemplate: (widget.mapThemeURL ?? '').isNotEmpty
              ? widget.mapThemeURL
              : 'https://{s}.tile.openstreetmap.fr/hot/{z}/{x}/{y}.png',
          subdomains: ['a', 'b', 'c'],
          // : 'https://tile.openstreetmap.fr/hot/{z}/{x}/{y}.png',
          userAgentPackageName: 'com.erboda.app',
          maxZoom: 20,
          keepBuffer: 3,
          panBuffer: 1,
          tileProvider: tileProvider,
          tileDisplay: const TileDisplay.fadeIn(
            duration: Duration(milliseconds: 200),
          ),
          errorTileCallback: (tile, error, _) {
            debugPrint('Error loading tile: $error');
          },
        ),

        // 2. Polylines (Stacked background + foreground for smooth look)
        if (widget.polylines.isNotEmpty &&
            widget.polylines
                .where((polyline) => polyline.points.isNotEmpty)
                .isNotEmpty)
          PolylineLayer(
            polylines: widget.polylines.map((polyline) {
              if (polyline.points.isEmpty) {
                return Polyline(
                  points: [],
                  color: Colors.transparent,
                  strokeWidth: 0.0,
                );
              }
              return Polyline(
                points:
                    polyline.points.map((point) => point.toLatLng()).toList(),
                color: widget.polylineColor ?? Colors.blueAccent,
                strokeWidth: 14.0,
                strokeCap: StrokeCap.round,
                strokeJoin: StrokeJoin.round,
              );
            }).toList(),
          ),

        // 3. Markers (Current location, Drivers, Destination)
        if (widget.markers.isNotEmpty)
          MarkerLayer(
            markers: widget.markers.map((marker) {
              return Marker(
                point: LatLng(marker.latitude, marker.longitude),
                width: 50.0,
                height: 50.0,
                child: marker.markerIcon?.icon ??
                    SizedBox
                        .shrink(), // Default to an empty widget if no icon is provided
              );
            }).toList(),
          ),
      ],
    );
  }
}
