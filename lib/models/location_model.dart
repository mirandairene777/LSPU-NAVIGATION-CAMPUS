enum LocationCategory { academic, administrative, facilities, services, recreational }

class Location {
  final String id;
  final String name;
  final LocationCategory category;
  final String description;
  final Map<String, double> coordinates;
  final Map<String, String?> details;

  Location({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.coordinates,
    required this.details,
  });

  factory Location.fromJson(Map<String, dynamic> json) {
    return Location(
      id: json['id'],
      name: json['name'],
      category: LocationCategory.values.firstWhere(
        (e) => e.toString().split('.').last == json['category'],
      ),
      description: json['description'],
      coordinates: Map<String, double>.from(json['coordinates']),
      details: Map<String, String?>.from(json['details'] ?? {}),
    );
  }
}
