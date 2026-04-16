import 'dart:math';

import 'package:flutter/material.dart';
import '../config/app_theme.dart';
import '../data/campus_data.dart';
import '../models/location_model.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({Key? key}) : super(key: key);

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  Location? selectedLocation;
  String activeCategory = 'all';
  String searchQuery = '';
  double zoom = 1.0;
  
  late Offset livePoint;

  @override
  void initState() {
    super.initState();
    livePoint = const Offset(52, 54);
    _startLiveTracking();
  }

  void _startLiveTracking() {
    Future.delayed(const Duration(milliseconds: 1800), () {
      if (mounted) {
        setState(() {
          final random = Random();
          livePoint = Offset(
            (livePoint.dx + (random.nextDouble() - 0.5) * 2.1).clamp(8, 92),
            (livePoint.dy + (random.nextDouble() - 0.5) * 1.7).clamp(8, 92),
          );
        });
        _startLiveTracking();
      }
    });
  }

  List<Location> get filteredLocations {
    return campusLocations.where((location) {
      final matchesCategory = activeCategory == 'all' ||
          location.category.toString().split('.').last == activeCategory;
      final matchesSearch = location.name.toLowerCase().contains(searchQuery.toLowerCase()) ||
          location.description.toLowerCase().contains(searchQuery.toLowerCase());
      return matchesCategory && matchesSearch;
    }).toList();
  }

  String getDistanceAndEta() {
    if (selectedLocation == null) {
      return 'Tracking live position... pick a location for route preview.';
    }
    
    final dx = selectedLocation!.coordinates['x']! - livePoint.dx;
    final dy = selectedLocation!.coordinates['y']! - livePoint.dy;
    final distance = sqrt(dx * dx + dy * dy);
    final km = (distance * 0.08).toStringAsFixed(2);
    final etaMinutes = ((distance * 0.8).toInt()).clamp(2, 999);
    
    return 'To ${selectedLocation!.name}: $km km, ETA ~$etaMinutes min';
  }

  Color _getCategoryColor(LocationCategory category) {
    switch (category) {
      case LocationCategory.academic:
        return AppTheme.primaryPurple;
      case LocationCategory.administrative:
        return AppTheme.accentGreen;
      case LocationCategory.facilities:
        return AppTheme.accentOrange;
      case LocationCategory.services:
        return AppTheme.accentPink;
      case LocationCategory.recreational:
        return AppTheme.accentCyan;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 900;
    final size = MediaQuery.of(context).size;

    if (isMobile) {
      return Column(
        children: [
          // Search and filter
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                TextField(
                  onChanged: (value) {
                    setState(() => searchQuery = value);
                  },
                  decoration: InputDecoration(
                    hintText: 'Search campus buildings...',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: searchQuery.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              setState(() => searchQuery = '');
                            },
                          )
                        : null,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Color(0xFFE0E7FF)),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                // Category filter
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: categories.map((cat) {
                      final isActive = activeCategory == cat['value'];
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: FilterChip(
                          label: Text(cat['label']!),
                          selected: isActive,
                          onSelected: (selected) {
                            setState(() {
                              activeCategory = cat['value']!;
                            });
                          },
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
          // Map
          Expanded(
            flex: 2,
            child: _buildMap(size),
          ),
          // Location list
          Expanded(
            child: _buildLocationList(),
          ),
        ],
      );
    }

    // Desktop layout
    return Row(
      children: [
        // Sidebar
        SizedBox(
          width: 340,
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Campus Map',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Google Maps-style campus navigation',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
              // Results card
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Results',
                              style: TextStyle(
                                fontSize: 10,
                                color: Colors.grey[600],
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              '${filteredLocations.length} ${filteredLocations.length == 1 ? 'Location' : 'Locations'}',
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        const Icon(Icons.list),
                      ],
                    ),
                  ),
                ),
              ),
              // Category filter
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: categories.map((cat) {
                          final isActive = activeCategory == cat['value'];
                          return Padding(
                            padding: const EdgeInsets.only(right: 4),
                            child: FilterChip(
                              label: Text(
                                cat['label']!,
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: isActive
                                      ? FontWeight.bold
                                      : FontWeight.normal,
                                ),
                              ),
                              selected: isActive,
                              onSelected: (selected) {
                                setState(() {
                                  activeCategory = cat['value']!;
                                });
                              },
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                ),
              ),
              // Search
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: TextField(
                  onChanged: (value) {
                    setState(() => searchQuery = value);
                  },
                  decoration: InputDecoration(
                    hintText: 'Search...',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: searchQuery.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              setState(() => searchQuery = '');
                            },
                          )
                        : null,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Color(0xFFE0E7FF)),
                    ),
                    isDense: true,
                  ),
                ),
              ),
              // Location list
              Expanded(
                child: _buildLocationList(),
              ),
            ],
          ),
        ),
        // Map area
        Expanded(
          child: Column(
            children: [
              Expanded(
                child: Container(
                  color: AppTheme.bgLight,
                  child: Stack(
                    children: [
                      _buildMap(size),
                      // Location details overlay
                      if (selectedLocation != null)
                        Positioned(
                          bottom: 16,
                          left: 16,
                          right: 16,
                          child: _buildLocationDetailsCard(),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMap(Size size) {
    return Container(
      color: AppTheme.bgLight,
      child: Stack(
        children: [
          // Map background
          CustomPaint(
            painter: MapPainter(
              livePoint: livePoint,
              selectedLocation: selectedLocation,
              locations: filteredLocations,
              getCategoryColor: _getCategoryColor,
              zoom: zoom,
            ),
            size: size,
          ),
          // Zoom controls
          Positioned(
            right: 16,
            top: 16,
            child: Column(
              children: [
                FloatingActionButton(
                  mini: true,
                  onPressed: () {
                    setState(() => zoom = (zoom + 0.1).clamp(1.0, 3.0));
                  },
                  child: const Icon(Icons.add),
                ),
                const SizedBox(height: 8),
                FloatingActionButton(
                  mini: true,
                  onPressed: () {
                    setState(() => zoom = (zoom - 0.1).clamp(1.0, 3.0));
                  },
                  child: const Icon(Icons.remove),
                ),
              ],
            ),
          ),
          // Live location marker
          Transform.translate(
            offset: Offset(
              livePoint.dx * size.width / 100,
              livePoint.dy * size.height / 100,
            ),
            child: Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 3),
                color: AppTheme.primaryBlue,
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.primaryBlue.withOpacity(0.5),
                    blurRadius: 8,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLocationList() {
    return Container(
      color: Colors.white,
      child: ListView.builder(
        itemCount: filteredLocations.length,
        itemBuilder: (context, index) {
          final location = filteredLocations[index];
          final isSelected = selectedLocation?.id == location.id;
          
          return Container(
            color: isSelected
                ? AppTheme.primaryBlue.withOpacity(0.1)
                : Colors.transparent,
            child: ListTile(
              onTap: () {
                setState(() => selectedLocation = location);
              },
              leading: Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: _getCategoryColor(location.category),
                ),
              ),
              title: Text(
                location.name,
                style: TextStyle(
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  fontSize: 12,
                ),
              ),
              subtitle: Text(
                location.category.toString().split('.').last.toUpperCase(),
                style: const TextStyle(fontSize: 10),
              ),
              selected: isSelected,
            ),
          );
        },
      ),
    );
  }

  Widget _buildLocationDetailsCard() {
    final location = selectedLocation!;
    
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        location.name,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Chip(
                        label: Text(
                          location.category.toString().split('.').last.toUpperCase(),
                          style: const TextStyle(fontSize: 10),
                        ),
                        backgroundColor: _getCategoryColor(location.category)
                            .withOpacity(0.2),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () {
                    setState(() => selectedLocation = null);
                  },
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              location.description,
              style: TextStyle(color: Colors.grey[700], fontSize: 12),
            ),
            const SizedBox(height: 12),
            if (location.details.isNotEmpty)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: location.details.entries.map((entry) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Row(
                      children: [
                        Text(
                          '${entry.key}: ',
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 11,
                            color: Colors.grey[700],
                          ),
                        ),
                        Expanded(
                          child: Text(
                            entry.value ?? 'N/A',
                            style: const TextStyle(fontSize: 11),
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                getDistanceAndEta(),
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.blue[900],
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MapPainter extends CustomPainter {
  final Offset livePoint;
  final Location? selectedLocation;
  final List<Location> locations;
  final Color Function(LocationCategory) getCategoryColor;
  final double zoom;

  MapPainter({
    required this.livePoint,
    required this.selectedLocation,
    required this.locations,
    required this.getCategoryColor,
    required this.zoom,
  });

  @override
  void paint(Canvas canvas, Size size) {
    // Draw grid
    final gridPaint = Paint()
      ..color = const Color(0xFFDDE5EE)
      ..strokeWidth = 1;

    const gridSize = 64;
    for (double i = 0; i < size.width; i += gridSize) {
      canvas.drawLine(Offset(i, 0), Offset(i, size.height), gridPaint);
    }
    for (double i = 0; i < size.height; i += gridSize) {
      canvas.drawLine(Offset(0, i), Offset(size.width, i), gridPaint);
    }

    // Draw roads (example paths)
    final roadPaint = Paint()
      ..color = const Color(0xFFCFD8E3)
      ..strokeWidth = 30;

    canvas.drawPath(
      _createRoadPath1(),
      roadPaint,
    );

    // Draw location markers
    for (var location in locations) {
      final x = location.coordinates['x']! * size.width / 100;
      final y = location.coordinates['y']! * size.height / 100;
      
      final isSelected = selectedLocation?.id == location.id;
      final color = getCategoryColor(location.category);
      
      // Outer circle
      canvas.drawCircle(
        Offset(x, y),
        isSelected ? 18 : 12,
        Paint()
          ..color = color.withOpacity(0.2)
          ..style = PaintingStyle.fill,
      );
      
      // Inner circle
      canvas.drawCircle(
        Offset(x, y),
        isSelected ? 14 : 10,
        Paint()
          ..color = color
          ..style = PaintingStyle.fill,
      );

      // Border
      if (isSelected) {
        canvas.drawCircle(
          Offset(x, y),
          16,
          Paint()
            ..color = color
            ..style = PaintingStyle.stroke
            ..strokeWidth = 3,
        );
      }
    }

    // Draw route line if location selected
    if (selectedLocation != null) {
      final targetX = selectedLocation!.coordinates['x']! * size.width / 100;
      final targetY = selectedLocation!.coordinates['y']! * size.height / 100;
      
      final routePaint = Paint()
        ..color = const Color(0xFF1a73e8)
        ..strokeWidth = 4;
      
      canvas.drawLine(
        Offset(livePoint.dx * size.width / 100, livePoint.dy * size.height / 100),
        Offset(targetX, targetY),
        routePaint,
      );
    }
  }

  Path _createRoadPath1() {
    final path = Path();
    path.moveTo(20, 120);
    path.cubicTo(120, 80, 220, 90, 400, 70);
    path.cubicTo(540, 56, 700, 82, 940, 50);
    return path;
  }

  @override
  bool shouldRepaint(MapPainter oldDelegate) {
    return oldDelegate.livePoint != livePoint ||
        oldDelegate.selectedLocation != selectedLocation ||
        oldDelegate.zoom != zoom;
  }
}
