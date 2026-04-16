import '../models/location_model.dart';

final List<Location> campusLocations = [
  Location(
    id: '1',
    name: 'Main Building',
    category: LocationCategory.administrative,
    description: 'Administrative offices and main campus services',
    coordinates: {'x': 50, 'y': 40},
    details: {
      'hours': 'Mon-Fri 8:00 AM - 5:00 PM',
      'contact': '(049) 501-0836',
    },
  ),
  Location(
    id: '2',
    name: 'College of Engineering Building',
    category: LocationCategory.academic,
    description: 'Engineering programs: Civil, Electrical, Mechanical, and Electronics Engineering',
    coordinates: {'x': 35, 'y': 55},
    details: {
      'hours': 'Mon-Sat 7:00 AM - 7:00 PM',
      'floor': '3 floors',
    },
  ),
  Location(
    id: '3',
    name: 'College of Arts and Sciences Building',
    category: LocationCategory.academic,
    description: 'IT, Computer Science, Mathematics, and Biology programs',
    coordinates: {'x': 65, 'y': 45},
    details: {
      'hours': 'Mon-Sat 7:00 AM - 7:00 PM',
      'floor': '4 floors',
    },
  ),
  Location(
    id: '4',
    name: 'Library',
    category: LocationCategory.facilities,
    description: 'Main library with extensive collection of books and digital resources',
    coordinates: {'x': 50, 'y': 30},
    details: {
      'hours': 'Mon-Sun 7:00 AM - 10:00 PM',
      'floor': '3 floors',
      'contact': '(049) 501-0837',
    },
  ),
  Location(
    id: '5',
    name: 'Student Center',
    category: LocationCategory.services,
    description: 'Cafeteria, student organizations, and recreational facilities',
    coordinates: {'x': 40, 'y': 35},
    details: {
      'hours': 'Mon-Sat 6:00 AM - 6:00 PM',
      'contact': '(049) 501-0838',
    },
  ),
  Location(
    id: '6',
    name: 'Sports Complex',
    category: LocationCategory.recreational,
    description: 'Basketball courts, volleyball courts, and fitness facilities',
    coordinates: {'x': 70, 'y': 60},
    details: {
      'hours': 'Mon-Sat 6:00 AM - 9:00 PM',
    },
  ),
  Location(
    id: '7',
    name: 'Medical Center',
    category: LocationCategory.services,
    description: 'Student health services and medical facilities',
    coordinates: {'x': 45, 'y': 50},
    details: {
      'hours': 'Mon-Fri 8:00 AM - 5:00 PM',
      'contact': '(049) 501-0839',
    },
  ),
  Location(
    id: '8',
    name: 'Auditorium',
    category: LocationCategory.facilities,
    description: 'Main auditorium for events and presentations',
    coordinates: {'x': 55, 'y': 55},
    details: {
      'capacity': '2000 seats',
    },
  ),
  Location(
    id: '9',
    name: 'Research Lab Building',
    category: LocationCategory.academic,
    description: 'Advanced research laboratories and facilities',
    coordinates: {'x': 60, 'y': 35},
    details: {
      'hours': 'Mon-Sat 8:00 AM - 6:00 PM',
      'floor': '2 floors',
    },
  ),
  Location(
    id: '10',
    name: 'Parking Area A',
    category: LocationCategory.facilities,
    description: 'Main parking area for students and faculty',
    coordinates: {'x': 25, 'y': 25},
    details: {
      'capacity': '500 spaces',
    },
  ),
];

final List<Map<String, String>> categories = [
  {'value': 'all', 'label': 'All'},
  {'value': 'academic', 'label': 'Academic'},
  {'value': 'administrative', 'label': 'Administrative'},
  {'value': 'facilities', 'label': 'Facilities'},
  {'value': 'services', 'label': 'Services'},
  {'value': 'recreational', 'label': 'Recreational'},
];

final List<Map<String, String>> programs = [
  {
    'name': 'Civil Engineering',
    'college': 'College of Engineering',
    'description': 'Design and build infrastructure projects',
  },
  {
    'name': 'Computer Science',
    'college': 'College of Arts and Sciences',
    'description': 'Software development and IT solutions',
  },
  {
    'name': 'Information Technology',
    'college': 'College of Arts and Sciences',
    'description': 'Digital transformation and technology management',
  },
  {
    'name': 'Electrical Engineering',
    'college': 'College of Engineering',
    'description': 'Power systems and electrical technologies',
  },
  {
    'name': 'Business Administration',
    'college': 'College of Business',
    'description': 'Management and business operations',
  },
];
