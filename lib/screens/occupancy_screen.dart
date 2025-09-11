import 'dart:async';
import 'package:flutter/material.dart';
import '../models/bus_occupancy.dart';
import '../services/api_service.dart';
import '../widgets/occupancy_card.dart';

class OccupancyScreen extends StatefulWidget {
  final ThemeMode themeMode;
  final VoidCallback toggleTheme;

  const OccupancyScreen({super.key, required this.themeMode, required this.toggleTheme});

  @override
  _OccupancyScreenState createState() => _OccupancyScreenState();
}

class _OccupancyScreenState extends State<OccupancyScreen>
    with SingleTickerProviderStateMixin {
  List<BusOccupancy> _busData = [];
  bool _showAll = false;
  bool _loading = true;
  Timer? _refreshTimer;
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: Duration(milliseconds: 300),
      vsync: this,
    );
    _fetchBusData();
    _startAutoRefresh();
  }

  void _startAutoRefresh() {
    _refreshTimer = Timer.periodic(Duration(seconds: 5), (_) {
      _fetchBusData();
    });
  }

  @override
  void dispose() {
    _refreshTimer?.cancel();
    _animationController.dispose();
    super.dispose();
  }

  Future<void> _fetchBusData() async {
    try {
      final data = await ApiService.fetchOccupancyData();
      // Sort by timestamp to ensure the latest data is first
      data.sort((a, b) => DateTime.parse(b.timestamp).compareTo(DateTime.parse(a.timestamp)));

      if (mounted) {
        setState(() {
          _busData = data;
          _loading = false;
        });

        // Trigger animation for smooth updates
        _animationController.reset();
        _animationController.forward();
      }
    } catch (e) {
      print("Error: $e");
      if (mounted) {
        setState(() => _loading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final visibleData = _showAll ? _busData : _busData.take(1).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text("SahYatri Live Bus Occupancy"),
        actions: [
          IconButton(
            icon: Icon(widget.themeMode == ThemeMode.dark
                ? Icons.light_mode
                : Icons.dark_mode),
            onPressed: widget.toggleTheme,
          ),
        ],
      ),
      body: _loading
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 16),
            Text('Loading bus occupancy data...'),
          ],
        ),
      )
          : Column(
        children: [
          Expanded(
            child: RefreshIndicator(
              onRefresh: _fetchBusData,
              child: AnimatedBuilder(
                animation: _animationController,
                builder: (context, child) {
                  return FadeTransition(
                    opacity: _animationController,
                    child: ListView.builder(
                      padding: EdgeInsets.only(bottom: 70),
                      itemCount: visibleData.length,
                      itemBuilder: (context, index) => OccupancyCard(
                        key: ValueKey(visibleData[index].id),
                        record: visibleData[index],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          Container(
            color: Theme.of(context).cardColor,
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Center(
              child: TextButton.icon(
                onPressed: _busData.length > 1 ? () {
                  setState(() => _showAll = !_showAll);
                } : null,
                icon: Icon(_showAll ? Icons.expand_less : Icons.expand_more),
                label: Text(_showAll ? "Show More (${_busData.length - 1} buses)" : "Show All (${_busData.length} buses)"),
              ),
            ),
          ),
        ],
      ),
    );
  }
}