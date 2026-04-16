import mongoose from 'mongoose';
import dotenv from 'dotenv';
import Location from './models/Location.js';
import connectDB from './config/database.js';

dotenv.config();

const lspuLocations = [
  {
    id: 'loc_main_bldg',
    name: 'Main Building',
    category: 'administrative',
    description: 'Administrative offices and main campus services',
    coordinates: {
      latitude: 14.34567,
      longitude: 121.45678,
    },
    details: {
      hours: 'Mon-Fri 8:00 AM - 5:00 PM',
      contact: '(049) 501-0836',
      floor: '5 floors',
      email: 'admin@lspu.edu.ph',
    },
    amenities: ['Restrooms', 'Parking', 'WiFi', 'Air Conditioning'],
    imageUrl: 'https://images.unsplash.com/photo-1593642632823-8f785ba67e45?w=400',
  },
  {
    id: 'loc_eng_bldg',
    name: 'College of Engineering Building',
    category: 'academic',
    description: 'Engineering programs: Civil, Electrical, Mechanical, and Electronics Engineering',
    coordinates: {
      latitude: 14.34512,
      longitude: 121.45612,
    },
    details: {
      hours: 'Mon-Sat 7:00 AM - 7:00 PM',
      floor: '3 floors',
      email: 'engineering@lspu.edu.ph',
    },
    amenities: ['Labs', 'Study Rooms', 'Cafeteria', 'Parking'],
    imageUrl: 'https://images.unsplash.com/photo-1581092918056-0c4c3acd3789?w=400',
  },
  {
    id: 'loc_arts_bldg',
    name: 'College of Arts and Sciences Building',
    category: 'academic',
    description: 'IT, Computer Science, Mathematics, and Biology programs',
    coordinates: {
      latitude: 14.34645,
      longitude: 121.45745,
    },
    details: {
      hours: 'Mon-Sat 7:00 AM - 7:00 PM',
      floor: '4 floors',
      email: 'artssciences@lspu.edu.ph',
    },
    amenities: ['Computer Labs', 'Library', 'Study Areas', 'Classrooms'],
    imageUrl: 'https://images.unsplash.com/photo-1604669260368-e7f0409c8c64?w=400',
  },
  {
    id: 'loc_library',
    name: 'Main Library',
    category: 'facilities',
    description: 'Main library with extensive collection of books and digital resources',
    coordinates: {
      latitude: 14.34590,
      longitude: 121.45690,
    },
    details: {
      hours: 'Mon-Sun 7:00 AM - 10:00 PM',
      floor: '3 floors',
      contact: '(049) 501-0837',
      email: 'library@lspu.edu.ph',
    },
    amenities: ['Reading Areas', 'Computer Access', 'WiFi', 'Study Rooms'],
    imageUrl: 'https://images.unsplash.com/photo-1507842217343-583f20270319?w=400',
  },
  {
    id: 'loc_student_center',
    name: 'Student Center',
    category: 'services',
    description: 'Cafeteria, student organizations, and recreational facilities',
    coordinates: {
      latitude: 14.34534,
      longitude: 121.45634,
    },
    details: {
      hours: 'Mon-Sat 6:00 AM - 6:00 PM',
      contact: '(049) 501-0838',
      email: 'studentcenter@lspu.edu.ph',
    },
    amenities: ['Cafeteria', 'Food Court', 'Meeting Rooms', 'WiFi'],
    imageUrl: 'https://images.unsplash.com/photo-1567521464027-f127ff144326?w=400',
  },
  {
    id: 'loc_sports',
    name: 'Sports Complex',
    category: 'recreational',
    description: 'Basketball courts, volleyball courts, and fitness facilities',
    coordinates: {
      latitude: 14.34712,
      longitude: 121.45812,
    },
    details: {
      hours: 'Mon-Sat 6:00 AM - 9:00 PM',
      contact: '(049) 501-0840',
    },
    amenities: ['Basketball Court', 'Volleyball Court', 'Gym', 'Lockers'],
    imageUrl: 'https://images.unsplash.com/photo-1517836357463-d25ddfcbf042?w=400',
  },
  {
    id: 'loc_med_center',
    name: 'Medical Center',
    category: 'services',
    description: 'Student health services and medical facilities',
    coordinates: {
      latitude: 14.34556,
      longitude: 121.45656,
    },
    details: {
      hours: 'Mon-Fri 8:00 AM - 5:00 PM',
      contact: '(049) 501-0839',
      email: 'medical@lspu.edu.ph',
    },
    amenities: ['Doctor Office', 'Pharmacy', 'First Aid', 'Waiting Area'],
    imageUrl: 'https://images.unsplash.com/photo-1576091160550-2173dba999ef?w=400',
  },
  {
    id: 'loc_auditorium',
    name: 'Auditorium',
    category: 'facilities',
    description: 'Main auditorium for events and presentations',
    coordinates: {
      latitude: 14.34578,
      longitude: 121.45678,
    },
    details: {
      capacity: '2000 seats',
      email: 'events@lspu.edu.ph',
    },
    amenities: ['Seating', 'Stage', 'Sound System', 'Parking'],
    imageUrl: 'https://images.unsplash.com/photo-1540575467063-178f50002cbc?w=400',
  },
  {
    id: 'loc_research_lab',
    name: 'Research Lab Building',
    category: 'academic',
    description: 'Advanced research laboratories and facilities',
    coordinates: {
      latitude: 14.34623,
      longitude: 121.45723,
    },
    details: {
      hours: 'Mon-Sat 8:00 AM - 6:00 PM',
      floor: '2 floors',
      email: 'research@lspu.edu.ph',
    },
    amenities: ['Labs', 'Equipment', 'Data Center', 'Office Spaces'],
    imageUrl: 'https://images.unsplash.com/photo-1530124566582-a618bc2615dc?w=400',
  },
  {
    id: 'loc_parking_a',
    name: 'Parking Area A',
    category: 'facilities',
    description: 'Main parking area for students and faculty',
    coordinates: {
      latitude: 14.34445,
      longitude: 121.45545,
    },
    details: {
      capacity: '500 spaces',
    },
    amenities: ['Parking Spaces', 'Security', 'Lighting', 'EV Charging'],
    imageUrl: 'https://images.unsplash.com/photo-1519905858463-9a827e72ade0?w=400',
  },
];

const seedDatabase = async () => {
  try {
    await connectDB();
    
    // Clear existing locations
    await Location.deleteMany({});
    
    // Insert new locations
    const inserted = await Location.insertMany(lspuLocations);
    
    console.log(`✅ Successfully seeded ${inserted.length} locations`);
    console.log('Database seeding completed!');
    
    process.exit(0);
  } catch (error) {
    console.error('❌ Error seeding database:', error);
    process.exit(1);
  }
};

seedDatabase();
