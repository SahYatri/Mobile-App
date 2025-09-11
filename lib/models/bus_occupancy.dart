class BusOccupancy {
  final int id;
  final String cameraId;
  final int occupancy;
  final int capacity;
  final String timestamp;
  final String? routeNumber;
  final String? destination;
  final String? location;

  BusOccupancy({
    required this.id,
    required this.cameraId,
    required this.occupancy,
    required this.capacity,
    required this.timestamp,
    this.routeNumber,
    this.destination,
    this.location,
  });

  factory BusOccupancy.fromJson(Map<String, dynamic> json) {
    return BusOccupancy(
      id: json['id'],
      cameraId: json['camera_id'],
      occupancy: json['occupancy'],
      capacity: json['capacity'],
      timestamp: json['timestamp'],
      routeNumber: json['route_number'],
      destination: json['destination'],
      location: json['location'],
    );
  }
}