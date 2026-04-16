# Campus Navigator Backend

Backend API for LSPU Campus Navigator - A real-time campus navigation system for first-year students.

## Setup Instructions

### Prerequisites
- Node.js 16+ and npm
- MongoDB (local or Atlas)
- Firebase account
- Google Maps API Key

### Installation

1. **Install dependencies:**
   ```bash
   npm install
   ```

2. **Configure environment variables:**
   - Copy `.env.example` to `.env`
   - Fill in your Firebase credentials
   - Add MongoDB URI
   - Add Google Maps API Key

3. **Start MongoDB:**
   ```bash
   # Local MongoDB
   mongod
   ```

4. **Seed the database with campus locations:**
   ```bash
   npm run seed
   ```

5. **Start the server:**
   ```bash
   npm run dev
   ```

The server will run on `http://localhost:3000`

## API Endpoints

### Locations
- `GET /api/locations` - Get all locations
- `GET /api/locations?category=academic&search=engineering` - Search locations
- `GET /api/locations/nearby?latitude=14.34567&longitude=121.45678&radius=1000` - Get nearby locations
- `GET /api/locations/category/:category` - Get locations by category
- `GET /api/locations/:id` - Get location by ID
- `POST /api/locations` - Create new location

### Navigation
- `POST /api/navigation/start` - Start navigation
- `POST /api/navigation/update-location` - Update user location during navigation
- `POST /api/navigation/complete/:navigationId` - Complete navigation
- `GET /api/navigation/history/:userId` - Get navigation history

### Users
- `POST /api/users` - Create/update user profile
- `GET /api/users/:uid` - Get user profile
- `POST /api/users/:uid/location` - Update user's live location
- `POST /api/users/:uid/favorites` - Add favorite location
- `DELETE /api/users/:uid/favorites` - Remove favorite location
- `POST /api/users/:uid/search-history` - Add to search history

## Real-time Features (WebSocket)

### Socket Events

**Client → Server:**
- `start_navigation` - Begin navigation session
- `update_location` - Send current location
- `destination_reached` - Signal arrival at destination
- `disconnect` - Close connection

**Server → Client:**
- `location_update` - Broadcast location updates
- `navigation_complete` - Notify when destination is reached

## Database Structure

### Locations Collection
```javascript
{
  id: String,
  name: String,
  category: String, // academic, administrative, facilities, services, recreational
  coordinates: { latitude: Number, longitude: Number },
  details: { hours, contact, floor, email, website },
  amenities: [String],
  visitorsToday: Number,
  rating: Number
}
```

### Users Collection
```javascript
{
  uid: String, // Firebase UID
  email: String,
  userType: String, // student, teacher, staff, visitor
  yearLevel: Number, // 1-5
  liveLocation: { latitude, longitude, timestamp },
  favoriteLocations: [ObjectId],
  searchHistory: [{ query, timestamp }],
  onCampus: Boolean
}
```

### Navigation Collection
```javascript
{
  userId: String,
  startLocation: { latitude, longitude, name },
  endLocation: ObjectId,
  route: [{ latitude, longitude, timestamp }],
  distance: Number,
  estimatedTime: Number,
  actualTime: Number,
  status: String // active, completed, cancelled
}
```

## Firebase Setup

1. Go to [Firebase Console](https://console.firebase.google.com)
2. Create a new project
3. Generate a new private key
4. Set up Realtime Database
5. Add credentials to `.env`

## Google Maps Integration

1. Get API Key from [Google Cloud Console](https://console.cloud.google.com)
2. Enable Maps SDK for web/mobile
3. Add to `.env`

## Features for First-Year Students

- 📍 Real-time campus navigation with live location tracking
- 🗺️ Interactive map with Google Maps integration
- 🔍 Smart search for buildings and facilities
- ⭐ Save favorite locations
- 📱 Works on mobile and desktop
- 👥 Find other students/teachers on campus
- 🚀 Quick directions like Waze

## Development

### Run tests
```bash
npm test
```

### Build for production
```bash
npm run build
```

## Troubleshooting

### MongoDB Connection Error
- Ensure MongoDB is running
- Check MONGODB_URI in .env
- Verify connection string format

### Firebase Authentication Error
- Verify service account credentials
- Check private key format (newlines should be \n)
- Ensure Firebase project is active

### Google Maps Not Loading
- Verify API key is enabled
- Check API quotas in Google Cloud Console
- Verify origins in CORS settings

## License

Part of LSPU Campus Navigator project
