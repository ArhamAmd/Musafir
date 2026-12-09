import '../models/vehicle.dart';

class VehicleData {
  VehicleData._();

  static const List<Vehicle> buses = [

    Vehicle(
      id: 'K-12',
      name: 'Campus Loop',
      type: 'Bus',
      latitude: 20.3552,
      longitude: 85.8180,
      eta: 4,
      distance: 0.85,
      status: 'Approaching',
    ),

    Vehicle(
      id: 'K-08',
      name: 'Patia Express',
      type: 'Bus',
      latitude: 20.3591,
      longitude: 85.8210,
      eta: 7,
      distance: 1.4,
      status: 'On the way',
    ),

    Vehicle(
      id: 'K-27',
      name: 'Nandankanan',
      type: 'Bus',
      latitude: 20.3620,
      longitude: 85.8150,
      eta: 11,
      distance: 2.5,
      status: 'In transit',
    ),
  ];

  static const List<Vehicle> evs = [

    Vehicle(
      id: 'EV-04',
      name: 'Campus Eco Shuttle',
      type: 'EV',
      latitude: 20.3540,
      longitude: 85.8175,
      eta: 2,
      distance: 0.4,
      status: 'Available',
    ),

    Vehicle(
      id: 'EV-07',
      name: 'Hostel Pod',
      type: 'EV',
      latitude: 20.3572,
      longitude: 85.8195,
      eta: 5,
      distance: 0.9,
      status: 'Available',
    ),

    Vehicle(
      id: 'EV-11',
      name: 'KIMS Express',
      type: 'EV',
      latitude: 20.3600,
      longitude: 85.8220,
      eta: 7,
      distance: 1.8,
      status: 'In transit',
    ),
  ];
}