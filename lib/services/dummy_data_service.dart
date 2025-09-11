import '../models/bus_occupancy.dart';

class DummyDataService {
  static List<BusOccupancy> get dummyBusData => [
    BusOccupancy(
      id: 101,
      cameraId: "CAM-002",
      occupancy: 15,
      capacity: 40,
      timestamp: DateTime.now().subtract(Duration(minutes: 5)).toIso8601String(),
      routeNumber: "10B",
      destination: "City Center",
      location: "Main Street",
    ),
    BusOccupancy(
      id: 102,
      cameraId: "CAM-003",
      occupancy: 35,
      capacity: 50,
      timestamp: DateTime.now().subtract(Duration(minutes: 10)).toIso8601String(),
      routeNumber: "22A",
      destination: "North Park",
      location: "Oak Avenue",
    ),
    BusOccupancy(
      id: 103,
      cameraId: "CAM-004",
      occupancy: 28,
      capacity: 45,
      timestamp: DateTime.now().subtract(Duration(minutes: 15)).toIso8601String(),
      routeNumber: "15C",
      destination: "Mall Complex",
      location: "Broadway",
    ),
    BusOccupancy(
      id: 104,
      cameraId: "CAM-005",
      occupancy: 42,
      capacity: 50,
      timestamp: DateTime.now().subtract(Duration(minutes: 20)).toIso8601String(),
      routeNumber: "8A",
      destination: "University",
      location: "College Road",
    ),
    BusOccupancy(
      id: 105,
      cameraId: "CAM-006",
      occupancy: 12,
      capacity: 35,
      timestamp: DateTime.now().subtract(Duration(minutes: 25)).toIso8601String(),
      routeNumber: "33B",
      destination: "Airport",
      location: "Highway Junction",
    ),
  ];
}