import 'dart:async';

import 'package:flutter/material.dart';

import '../../constants/app_colors.dart';
import '../../models/vehicle.dart';
import '../../widgets/vehicle_card.dart';
import '../../widgets/vehicle_map.dart';

class VehicleNavigationScreen extends StatefulWidget {
  final String title;
  final List<Vehicle> vehicles;
  final bool isBus;

  const VehicleNavigationScreen({
    super.key,
    required this.title,
    required this.vehicles,
    required this.isBus,
  });

  @override
  State<VehicleNavigationScreen> createState() =>
      _VehicleNavigationScreenState();
}

class _VehicleNavigationScreenState
    extends State<VehicleNavigationScreen> {

  late Vehicle selectedVehicle;

  int remainingEta = 0;

  Timer? timer;

  @override
  void initState() {
    super.initState();

    if (widget.vehicles.isNotEmpty) {
      selectedVehicle = widget.vehicles.first;
      remainingEta = selectedVehicle.eta;
    }
  }

  void selectVehicle(Vehicle vehicle) {

    timer?.cancel();

    setState(() {
      selectedVehicle = vehicle;
      remainingEta = vehicle.eta;
    });
  }

  void showNotification(String message) {

    ScaffoldMessenger.of(context)
        .hideCurrentSnackBar();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),

        backgroundColor: AppColors.primary,

        behavior: SnackBarBehavior.floating,

        duration: const Duration(seconds: 2),

        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
      ),
    );
  }

  void startSimulation() {

    timer?.cancel();

    setState(() {
      remainingEta = selectedVehicle.eta;
    });

    timer = Timer.periodic(
      const Duration(seconds: 3),

      (timer) {

        if (remainingEta > 0) {
          setState(() {
            remainingEta--;
          });
        }

        if (remainingEta == 5) {
          showNotification(
            '${selectedVehicle.id} is 5 minutes away.',
          );
        }

        if (remainingEta == 1) {
          showNotification(
            '${selectedVehicle.id} is approaching your location.',
          );
        }

        if (remainingEta == 0) {
          timer.cancel();

          showNotification(
            'Your selected vehicle has arrived.',
          );
        }
      },
    );
  }

  @override
  void dispose() {
    timer?.cancel();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    if (widget.vehicles.isEmpty) {
      return Scaffold(
        appBar: AppBar(
          title: Text(widget.title),
        ),

        body: const Center(
          child: Text('No vehicles available nearby'),
        ),
      );
    }

    return Scaffold(

      appBar: AppBar(
        backgroundColor: AppColors.white,

        title: Text(
          widget.title,

          style: const TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.bold,
            color: AppColors.primary,
          ),
        ),

        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),

            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 7,
            ),

            decoration: BoxDecoration(
              color: AppColors.lime,

              borderRadius: BorderRadius.circular(20),
            ),

            child: Text(
              '${widget.vehicles.length} nearby',

              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppColors.primary,
              ),
            ),
          ),
        ],
      ),

      body: Column(
        children: [

          // Google Maps section

          Expanded(
            flex: 4,

            child: VehicleMap(
              vehicles: widget.vehicles,

              selectedVehicle: selectedVehicle,

              remainingEta: remainingEta,

              onVehicleSelected: selectVehicle,
            ),
          ),

          // Vehicle details section

          Expanded(
            flex: 5,

            child: Container(
              width: double.infinity,

              decoration: const BoxDecoration(
                color: AppColors.white,

                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(24),
                ),
              ),

              child: ListView(
                padding: const EdgeInsets.all(16),

                children: [

                  VehicleCard(
                    vehicle: selectedVehicle,
                    remainingEta: remainingEta,
                  ),

                  const SizedBox(height: 10),

                  TextButton.icon(
                    onPressed: startSimulation,

                    icon: const Icon(
                      Icons.play_circle_outline,
                    ),

                    label: const Text(
                      'Simulate vehicle movement',
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    widget.isBus
                        ? 'Nearby Buses'
                        : 'Nearby EV Listings',

                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),

                  const SizedBox(height: 12),

                  ...widget.vehicles.map((vehicle) {

                    bool isSelected =
                        vehicle.id == selectedVehicle.id;

                    return Container(
                      margin: const EdgeInsets.only(
                        bottom: 12,
                      ),

                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFFF1FFD4)
                            : AppColors.white,

                        borderRadius:
                            BorderRadius.circular(16),

                        border: Border.all(
                          color: isSelected
                              ? AppColors.primary
                              : AppColors.border,
                        ),
                      ),

                      child: ListTile(

                        onTap: () {
                          selectVehicle(vehicle);
                        },

                        leading: CircleAvatar(
                          backgroundColor:
                              AppColors.primary,

                          child: Icon(
                            widget.isBus
                                ? Icons.directions_bus
                                : Icons.electric_car,

                            color: AppColors.lime,
                          ),
                        ),

                        title: Text(
                          '${vehicle.id} • ${vehicle.name}',

                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),

                        subtitle: Text(
                          isSelected
                              ? 'Selected'
                              : vehicle.status,

                          style: const TextStyle(
                            fontSize: 12,
                          ),
                        ),

                        trailing: Text(
                          isSelected
                              ? '$remainingEta min'
                              : '${vehicle.eta} min',

                          style: const TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}