import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/bus_occupancy.dart';
import 'dummy_data_service.dart';

class ApiService {
  static const String apiUrl = "https://bus-api-ihcu.onrender.com/api/occupancy";

  static Future<List<BusOccupancy>> fetchOccupancyData() async {
    try {
      final response = await http.get(Uri.parse(apiUrl));
      if (response.statusCode == 200) {
        List<dynamic> data = jsonDecode(response.body);
        List<BusOccupancy> liveData = data.map((json) => BusOccupancy.fromJson(json)).toList();

        // Combine live data with dummy data, ensuring live data comes first
        List<BusOccupancy> dummyData = DummyDataService.dummyBusData;
        List<BusOccupancy> combinedData = [...liveData, ...dummyData];

        return combinedData;
      } else {
        // If API fails, return only the dummy data
        print("API returned status code: ${response.statusCode}");
        return DummyDataService.dummyBusData;
      }
    } catch (e) {
      // In case of any exception, return dummy data
      print("API fetch failed, returning dummy data: $e");
      return DummyDataService.dummyBusData;
    }
  }
}