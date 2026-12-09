import 'package:flutter/material.dart';
import '../../constants/app_colors.dart';
import '../navigation/bus_screen.dart';
import '../navigation/ev_screen.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../../data/vehicle_data.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.secondary,

      body: SafeArea(
        bottom: false,

        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(20),

              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),

                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),

                        child: const Icon(
                          Icons.route_rounded,
                          color: AppColors.primary,
                        ),
                      ),

                      const SizedBox(width: 12),

                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            Text(
                              'MUSAFIR',
                              style: TextStyle(
                                color: AppColors.white,
                                fontSize: 21,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            Text(
                              'KIIT Campus Transit',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),

                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),

                        decoration: BoxDecoration(
                          color: AppColors.lime,
                          borderRadius: BorderRadius.circular(20),
                        ),

                        child: const Text(
                          'Demo',
                          style: TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // Location card
                  Container(
                    padding: const EdgeInsets.all(16),

                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(18),
                    ),

                    child: const Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: AppColors.lime,

                          child: Icon(
                            Icons.location_on_rounded,
                            color: AppColors.primary,
                          ),
                        ),

                        SizedBox(width: 14),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Text(
                                'Current Location',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 12,
                                ),
                              ),

                              SizedBox(height: 4),

                              Text(
                                'KIIT University, Bhubaneswar',
                                style: TextStyle(
                                  color: AppColors.white,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),

                              Text(
                                'Patia, Odisha',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Main white section
            Expanded(
              child: Container(
                width: double.infinity,

                decoration: const BoxDecoration(
                  color: AppColors.background,

                  borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
                ),

                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      const Text(
                        'Live Map Preview',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),

                      const SizedBox(height: 14),

                      // Temporary map placeholder
                     SizedBox(
                      height: 200,
                      width: double.infinity,
                      child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: GoogleMap(
                        initialCameraPosition: const CameraPosition(
                          target: LatLng(20.3548, 85.8161),
                          zoom: 14,
                                          ),
                        zoomControlsEnabled: false,
                        myLocationButtonEnabled: false,
                        mapToolbarEnabled: false,
                        markers: {
                          Marker(
                            markerId: const MarkerId('user'),
                            position: const LatLng(20.3548, 85.8161),
                            icon: BitmapDescriptor.defaultMarkerWithHue(
                              BitmapDescriptor.hueAzure,
                            ),
                            infoWindow: const InfoWindow(title: 'KIIT · Sample location'),
                          ),
                          for (final vehicle in [...VehicleData.buses, ...VehicleData.evs])
                            Marker(
                              markerId: MarkerId(vehicle.id),
                              position: LatLng(vehicle.latitude, vehicle.longitude),
                              icon: BitmapDescriptor.defaultMarkerWithHue(
                                vehicle.type == 'Bus'
                  ? BitmapDescriptor.hueViolet
                  : BitmapDescriptor.hueGreen,
            ),
            infoWindow: InfoWindow(
              title: '${vehicle.id} • ${vehicle.name}',
              snippet: 'ETA: ${vehicle.eta} min',
            ),
          ),
      },
    ),
  ),
),

                      const SizedBox(height: 24),

                      const Text(
                        'Select Transit Mode',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),

                      const SizedBox(height: 14),

                      // Bus card
                      transitCard(
                        title: 'Bus Navigation',
                        subtitle: 'Find nearby campus buses',
                        icon: Icons.directions_bus_rounded,
                        isDark: true,

                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const BusScreen(),
                            ),
                          );
                        },
                      ),

                      const SizedBox(height: 14),

                      // EV card
                      transitCard(
                        title: 'EV Navigation',
                        subtitle: 'Find nearby electric vehicles',
                        icon: Icons.electric_car_rounded,
                        isDark: false,

                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const EvScreen(),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,

        backgroundColor: AppColors.white,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.textSecondary,

        onTap: (index) {
          if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const BusScreen()),
            );
          }

          if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const EvScreen()),
            );
          }
        },

        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_rounded),
            label: 'Home',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.directions_bus_rounded),
            label: 'Buses',
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.electric_car_rounded),
            label: 'EVs',
          ),
        ],
      ),
    );
  }

  // Reusable transit card

  Widget transitCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required bool isDark,
    required VoidCallback onTap,
  }) {
    return Material(
      color: isDark ? AppColors.primary : AppColors.white,

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),

        side: BorderSide(color: isDark ? AppColors.primary : AppColors.border),
      ),

      clipBehavior: Clip.antiAlias,

      child: InkWell(
        onTap: onTap,

        child: Padding(
          padding: const EdgeInsets.all(18),

          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),

                decoration: BoxDecoration(
                  color: isDark ? AppColors.lime : AppColors.primary,

                  borderRadius: BorderRadius.circular(14),
                ),

                child: Icon(
                  icon,
                  color: isDark ? AppColors.primary : AppColors.lime,
                ),
              ),

              const SizedBox(width: 14),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Text(
                      title,

                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,

                        color: isDark ? AppColors.white : AppColors.primary,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      subtitle,

                      style: TextStyle(
                        fontSize: 12,

                        color: isDark
                            ? Colors.white70
                            : AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),

              CircleAvatar(
                radius: 17,

                backgroundColor: isDark ? AppColors.lime : AppColors.primary,

                child: Icon(
                  Icons.arrow_forward_rounded,
                  size: 19,

                  color: isDark ? AppColors.primary : AppColors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
