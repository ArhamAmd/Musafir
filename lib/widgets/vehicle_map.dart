import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../constants/app_colors.dart';
import '../models/vehicle.dart';

class VehicleMap extends StatefulWidget {
  final List<Vehicle> vehicles;
  final Vehicle selectedVehicle;
  final int remainingEta;
  final ValueChanged<Vehicle> onVehicleSelected;

  const VehicleMap({
    super.key,
    required this.vehicles,
    required this.selectedVehicle,
    required this.remainingEta,
    required this.onVehicleSelected,
  });

  @override
  State<VehicleMap> createState() =>
      _VehicleMapState();
}

class _VehicleMapState extends State<VehicleMap> {

  GoogleMapController? mapController;

  // Set this to true after configuring the Maps API key.

  static const bool mapsEnabled = true;

  static const LatLng userLocation = LatLng(
    20.3548,
    85.8161,
  );

  LatLng getVehiclePosition(Vehicle vehicle) {

    if (vehicle.id != widget.selectedVehicle.id) {
      return LatLng(
        vehicle.latitude,
        vehicle.longitude,
      );
    }

    double progress = vehicle.eta == 0
        ? 1.0
        : 1 - widget.remainingEta / vehicle.eta;

    double latitude = vehicle.latitude +
        (userLocation.latitude - vehicle.latitude) *
            progress;

    double longitude = vehicle.longitude +
        (userLocation.longitude - vehicle.longitude) *
            progress;

    return LatLng(latitude, longitude);
  }

  Set<Marker> createMarkers() {

    Set<Marker> markers = {};

    // User location marker

    markers.add(
      Marker(
        markerId: const MarkerId('user'),

        position: userLocation,

        icon: BitmapDescriptor.defaultMarkerWithHue(
          BitmapDescriptor.hueAzure,
        ),

        infoWindow: const InfoWindow(
          title: 'Your Location',
          snippet: 'KIIT University • Sample location',
        ),
      ),
    );

    // Vehicle markers

    for (Vehicle vehicle in widget.vehicles) {

      bool isSelected =
          vehicle.id == widget.selectedVehicle.id;

      markers.add(
        Marker(
          markerId: MarkerId(vehicle.id),

          position: getVehiclePosition(vehicle),

          icon: BitmapDescriptor.defaultMarkerWithHue(
            isSelected
                ? 80.0
                : vehicle.type == 'Bus'
                    ? BitmapDescriptor.hueViolet
                    : BitmapDescriptor.hueOrange,
          ),

          infoWindow: InfoWindow(
            title: vehicle.id,
            snippet: vehicle.name,
          ),

          onTap: () {
            widget.onVehicleSelected(vehicle);
          },
        ),
      );
    }

    return markers;
  }

  Set<Polyline> createRoute() {
    return {
      Polyline(
        polylineId: const PolylineId('selected_route'),

        color: AppColors.primary,

        width: 5,

        points: [
          getVehiclePosition(widget.selectedVehicle),
          userLocation,
        ],
      ),
    };
  }

  @override
  void didUpdateWidget(VehicleMap oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.selectedVehicle.id !=
        widget.selectedVehicle.id) {

      mapController?.animateCamera(
        CameraUpdate.newLatLng(
          getVehiclePosition(widget.selectedVehicle),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    if (!mapsEnabled) {
      return Container(
        color: const Color(0xFFE8EEF5),

        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,

            children: [

              const Icon(
                Icons.map_outlined,
                size: 60,
                color: AppColors.primary,
              ),

              const SizedBox(height: 12),

              const Text(
                'Map preview',

                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              Text(
                'Selected: ${widget.selectedVehicle.id}',
              ),

              const SizedBox(height: 8),

              const Text(
                'Google Maps setup pending',
                style: TextStyle(
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return GoogleMap(

      initialCameraPosition: const CameraPosition(
        target: userLocation,
        zoom: 13.8,
      ),

      markers: createMarkers(),

      polylines: createRoute(),

      zoomControlsEnabled: true,

      zoomGesturesEnabled: true,

      scrollGesturesEnabled: true,

      rotateGesturesEnabled: true,

      myLocationEnabled: false,

      myLocationButtonEnabled: false,

      mapToolbarEnabled: false,

      onMapCreated: (controller) {
        mapController = controller;
      },
    );
  }
}