import 'package:flutter/material.dart';

import '../../data/vehicle_data.dart';
import 'vehicle_navigation_screen.dart';

class EvScreen extends StatelessWidget {
  const EvScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const VehicleNavigationScreen(
      title: 'EV Navigation',

      vehicles: VehicleData.evs,

      isBus: false,
    );
  }
}