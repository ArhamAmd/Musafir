import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../models/vehicle.dart';

class VehicleCard extends StatelessWidget {
  final Vehicle vehicle;
  final int remainingEta;

  const VehicleCard({
    super.key,
    required this.vehicle,
    required this.remainingEta,
  });

  @override
  Widget build(BuildContext context) {

    final double distance = vehicle.eta == 0
        ? 0
        : vehicle.distance * remainingEta / vehicle.eta;

    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: AppColors.primary,

        borderRadius: BorderRadius.circular(20),
      ),

      child: Column(
        children: [

          Row(
            children: [

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),

                decoration: BoxDecoration(
                  color: AppColors.lime,

                  borderRadius: BorderRadius.circular(20),
                ),

                child: Text(
                  vehicle.id,

                  style: const TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Text(
                  vehicle.name,

                  style: const TextStyle(
                    color: AppColors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              Icon(
                vehicle.type == 'Bus'
                    ? Icons.directions_bus
                    : Icons.electric_car,

                color: AppColors.lime,
              ),
            ],
          ),

          const SizedBox(height: 18),

          const Divider(
            color: Colors.white24,
          ),

          const SizedBox(height: 12),

          Row(
            children: [

              Expanded(
                child: information(
                  'ETA',
                  '$remainingEta min',
                ),
              ),

              Expanded(
                child: information(
                  'Distance',
                  distance < 1
                      ? '${(distance * 1000).round()} m'
                      : '${distance.toStringAsFixed(1)} km',
                ),
              ),

              Expanded(
                child: information(
                  'Status',

                  remainingEta == 0
                      ? 'Arrived'
                      : remainingEta < vehicle.eta
                          ? 'Approaching'
                          : vehicle.status,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget information(String title, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [

        Text(
          title,

          style: const TextStyle(
            color: Colors.white70,
            fontSize: 12,
          ),
        ),

        const SizedBox(height: 5),

        Text(
          value,

          style: const TextStyle(
            color: AppColors.lime,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}