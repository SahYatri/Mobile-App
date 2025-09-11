import 'package:flutter/material.dart';
import 'package:timeago/timeago.dart' as timeago;
import '../models/bus_occupancy.dart';

class OccupancyCard extends StatelessWidget {
  final BusOccupancy record;

  const OccupancyCard({super.key, required this.record});

  // Helper method for granular occupancy colors
  Color _getOccupancyColor(double percent) {
    if (percent >= 1.0) return Colors.red;
    if (percent >= 0.75) return Colors.orange;
    if (percent >= 0.5) return Colors.yellow;
    return Colors.green;
  }

  @override
  Widget build(BuildContext context) {
    double percent = record.occupancy / record.capacity;

    // Parse timestamp and get relative time
    DateTime parsedTime = DateTime.parse(record.timestamp).toLocal();
    String relativeTime = timeago.format(parsedTime);

    // Calculate percentage text
    String percentageText = "${(percent * 100).toStringAsFixed(0)}%";

    return Card(
      elevation: 3,
      margin: EdgeInsets.symmetric(vertical: 10, horizontal: 15),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Bus title
            Text(
                "Bus: ${record.cameraId}",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)
            ),
            SizedBox(height: 8),

            // Additional bus details (if available)
            if (record.routeNumber != null) ...[
              Text(
                  "Route: ${record.routeNumber}",
                  style: TextStyle(fontSize: 14, color: Colors.grey[600])
              ),
              SizedBox(height: 4),
            ],
            if (record.destination != null) ...[
              Text(
                  "Destination: ${record.destination}",
                  style: TextStyle(fontSize: 14, color: Colors.grey[600])
              ),
              SizedBox(height: 4),
            ],
            if (record.location != null) ...[
              Text(
                  "Location: ${record.location}",
                  style: TextStyle(fontSize: 14, color: Colors.grey[600])
              ),
              SizedBox(height: 8),
            ],

            // Occupancy with percentage
            Text(
                "Occupancy: ${record.occupancy}/${record.capacity} ($percentageText)",
                style: TextStyle(fontSize: 16)
            ),
            SizedBox(height: 10),

            // Animated progress bar with percentage overlay
            Stack(
              children: [
                TweenAnimationBuilder<double>(
                  tween: Tween<double>(begin: 0, end: percent),
                  duration: Duration(milliseconds: 500),
                  builder: (context, value, _) => LinearProgressIndicator(
                    value: value,
                    minHeight: 12,
                    backgroundColor: Colors.grey[300],
                    valueColor: AlwaysStoppedAnimation<Color>(_getOccupancyColor(value)),
                  ),
                ),
                // Percentage text overlay on progress bar
                Positioned.fill(
                  child: Center(
                    child: Text(
                      percentageText,
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: percent > 0.5 ? Colors.white : Colors.black87,
                        shadows: [
                          Shadow(
                            offset: Offset(0.5, 0.5),
                            blurRadius: 1.0,
                            color: Colors.black26,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),

            // Relative time
            Text(
              "Last updated: $relativeTime",
              style: TextStyle(fontSize: 13, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}