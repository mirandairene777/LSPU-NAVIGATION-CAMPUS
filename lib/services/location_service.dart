import 'package:geolocator/geolocator.dart';
import 'package:location/location.dart' as location_pkg;

class LocationService {
  static final LocationService _instance = LocationService._internal();
  late location_pkg.Location _locationController;

  factory LocationService() {
    return _instance;
  }

  LocationService._internal() {
    _locationController = location_pkg.Location();
  }

  // Request location permissions
  static Future<bool> requestLocationPermission() async {
    final permission = await Geolocator.checkPermission();
    
    if (permission == LocationPermission.denied) {
      final result = await Geolocator.requestPermission();
      return result == LocationPermission.whileInUse ||
          result == LocationPermission.always;
    }
    
    if (permission == LocationPermission.deniedForever) {
      // Open app settings
      await Geolocator.openLocationSettings();
      return false;
    }
    
    return true;
  }

  // Get current position
  static Future<Position?> getCurrentLocation() async {
    try {
      final hasPermission = await requestLocationPermission();
      
      if (!hasPermission) {
        return null;
      }

      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.best,
        timeLimit: const Duration(seconds: 10),
      );
      
      return position;
    } catch (e) {
      print('Error getting current location: $e');
      return null;
    }
  }

  // Stream of location updates
  static Stream<Position> getLocationStream({
    LocationAccuracy accuracy = LocationAccuracy.best,
    int distanceFilter = 10, // meters
  }) {
    return Geolocator.getPositionStream(
      accuracy: accuracy,
      distanceFilter: distanceFilter,
    );
  }

  // Calculate distance between two points
  static double calculateDistance(
    double startLatitude,
    double startLongitude,
    double endLatitude,
    double endLongitude,
  ) {
    return Geolocator.distanceBetween(
      startLatitude,
      startLongitude,
      endLatitude,
      endLongitude,
    );
  }

  // Check if location services are enabled
  static Future<bool> isLocationServiceEnabled() async {
    return await Geolocator.isLocationServiceEnabled();
  }
}
