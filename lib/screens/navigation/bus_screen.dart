import 'package:flutter/material.dart';

import '../../data/vehicle_data.dart';
import 'vehicle_navigation_screen.dart';

class BusScreen extends StatelessWidget {
  const BusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const VehicleNavigationScreen(
      title: 'Bus Navigation',

      vehicles: VehicleData.buses,

      isBus: true,
    );
  }
}