class Vehicle {
  final String id;
  final String name;
  final String type;
  final double latitude;
  final double longitude;
  final int eta;
  final double distance;
  final String status;

  const Vehicle({
    required this.id,
    required this.name,
    required this.type,
    required this.latitude,
    required this.longitude,
    required this.eta,
    required this.distance,
    required this.status,
  });
}