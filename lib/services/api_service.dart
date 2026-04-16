import 'package:http/http.dart' as http;
import 'dart:convert';

class ApiService {
  static const String baseUrl = 'http://localhost:3000/api';
  
  // Set to your actual backend URL when deployed
  // static const String baseUrl = 'https://campus-navigator-api.com/api';

  static Future<dynamic> get(String endpoint) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl$endpoint'),
        headers: {'Content-Type': 'application/json'},
      ).timeout(const Duration(seconds: 30));

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to load data: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('API Error: $e');
    }
  }

  static Future<dynamic> post(String endpoint, Map<String, dynamic> body) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl$endpoint'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(body),
      ).timeout(const Duration(seconds: 30));

      if (response.statusCode == 200 || response.statusCode == 201) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('API Error: $e');
    }
  }

  // Location endpoints
  static Future<dynamic> getAllLocations() async {
    return get('/locations');
  }

  static Future<dynamic> searchLocations(String query) async {
    return get('/locations/search?query=$query');
  }

  static Future<dynamic> getLocationsByCategory(String category) async {
    return get('/locations/category/$category');
  }

  static Future<dynamic> getNearbyLocations(double latitude, double longitude, [int radius = 1000]) async {
    return get('/locations/nearby?latitude=$latitude&longitude=$longitude&radius=$radius');
  }

  static Future<dynamic> getLocationById(String id) async {
    return get('/locations/$id');
  }

  // Navigation endpoints
  static Future<dynamic> startNavigation(String userId, Map<String, double> startLocation, String endLocationId) async {
    return post('/navigation/start', {
      'userId': userId,
      'startLocation': startLocation,
      'endLocationId': endLocationId,
    });
  }

  static Future<dynamic> updateLocation(String navigationId, double latitude, double longitude) async {
    return post('/navigation/update-location', {
      'navigationId': navigationId,
      'latitude': latitude,
      'longitude': longitude,
    });
  }

  static Future<dynamic> completeNavigation(String navigationId) async {
    return post('/navigation/complete/$navigationId', {});
  }

  static Future<dynamic> getNavigationHistory(String userId) async {
    return get('/navigation/history/$userId');
  }

  // User endpoints
  static Future<dynamic> createUser(Map<String, dynamic> userData) async {
    return post('/users', userData);
  }

  static Future<dynamic> getUserProfile(String uid) async {
    return get('/users/$uid');
  }

  static Future<dynamic> updateUserLocation(String uid, double latitude, double longitude) async {
    return post('/users/$uid/location', {
      'latitude': latitude,
      'longitude': longitude,
    });
  }

  static Future<dynamic> addFavorite(String uid, String locationId) async {
    return post('/users/$uid/favorites', {
      'uid': uid,
      'locationId': locationId,
    });
  }

  static Future<dynamic> removeFavorite(String uid, String locationId) async {
    return post('/users/$uid/favorites', {
      'uid': uid,
      'locationId': locationId,
    });
  }

  static Future<dynamic> addSearchHistory(String uid, String query) async {
    return post('/users/$uid/search-history', {
      'uid': uid,
      'query': query,
    });
  }
}
