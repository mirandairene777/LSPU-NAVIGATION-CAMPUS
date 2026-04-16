# LSPU Campus Navigator - Flutter Version

A modern Flutter web/desktop application for navigating the Laguna State Polytechnic University (LSPU) Santa Cruz campus.

## Features

- 🗺️ **Interactive Campus Map** - Navigate through the campus with an interactive map
- 🔍 **Smart Search** - Find buildings, facilities, and services quickly
- 🏷️ **Category Filtering** - Filter locations by category (Academic, Administrative, Facilities, Services, Recreational)
- 📱 **Responsive Design** - Works seamlessly on mobile, tablet, desktop, and web
- 🎨 **Modern UI** - Beautiful Material Design 3 interface with custom theming
- 📍 **Real-time Location Tracking** - Simulated live position tracking with route previews

## Project Structure

```
campus_navigator_flutter/
├── lib/
│   ├── main.dart              # App entry point
│   ├── config/
│   │   ├── app_routes.dart    # Navigation routes
│   │   └── app_theme.dart     # Theme configuration
│   ├── screens/
│   │   ├── home_screen.dart   # Home page
│   │   ├── map_screen.dart    # Interactive campus map
│   │   ├── programs_screen.dart  # Academic programs
│   │   ├── directory_screen.dart # Campus directory
│   │   └── about_screen.dart   # About page
│   ├── widgets/
│   │   ├── layout.dart        # Main app layout
│   │   └── gradient_card.dart  # Reusable gradient card
│   ├── models/
│   │   └── location_model.dart # Location data model
│   └── data/
│       └── campus_data.dart   # Campus locations and data
└── test/
    └── widget_test.dart       # Basic widget tests
```

## Getting Started

### Prerequisites
- Flutter SDK 3.11.4 or higher
- Dart SDK (included with Flutter)
- A web browser or desktop environment

### Installation

1. **Navigate to the project:**
   ```bash
   cd campus_navigator_flutter
   ```

2. **Get dependencies:**
   ```bash
   flutter pub get
   ```

3. **Enable web (if not already enabled):**
   ```bash
   flutter config --enable-web
   ```

## Running the App

### Web (Browser)
```bash
flutter run -d web
```

### Desktop (Windows)
```bash
flutter run -d windows
```

### Desktop (macOS)
```bash
flutter run -d macos
```

### Desktop (Linux)
```bash
flutter run -d linux
```

## Building for Production

### Web Build
```bash
flutter build web --release
```
The built web app will be in `build/web/`

### Windows Build
```bash
flutter build windows --release
```

### macOS Build
```bash
flutter build macos --release
```

### Linux Build
```bash
flutter build linux --release
```

## Testing

Run tests with:
```bash
flutter test
```

## Dependencies

Key dependencies used in this project:
- **go_router** - Modern routing and navigation
- **google_fonts** - Beautiful Google Fonts integration
- **cached_network_image** - Efficient image caching
- **provider** - State management (optional, included for scalability)

## Architecture

The app follows a clean architecture pattern:

1. **Screens** - Full-page widgets representing different routes
2. **Widgets** - Reusable UI components
3. **Models** - Data structures (Location, etc.)
4. **Data** - Static data and data access layer
5. **Config** - Theme and routing configuration

## Responsive Design

The app is fully responsive:
- **Mobile** (<900px width) - Uses bottom navigation and stack layout
- **Tablet** (900-1200px) - Uses sidebar with main content
- **Desktop** (>1200px) - Extended navigation rail with full content

## Converting from React

This project was converted from a React TypeScript web application:
- React Router → Go Router (Flutter)
- Tailwind CSS → Flutter Material 3 styling
- Radix UI components → Flutter widgets
- React state → Flutter setState (with provider option for complex state)

## Features in Detail

### Home Page
- Hero section with campus information
- Quick access cards for main features
- Key features overview

### Campus Map
- Interactive map with location markers
- Search and category filtering
- Live location tracking simulation
- Route preview with distance and ETA
- Zoom controls
- Desktop sidebar and mobile bottom sheet layouts

### Programs
- Display of academic programs
- Organized by college
- Hover effects and animations

### Directory
- Campus departments and offices
- Contact information
- Easy-to-access contact cards

### About
- University information
- Mission and vision
- Core values
- Campus highlights

## Customization

### Changing Theme Colors
Edit `lib/config/app_theme.dart` to modify the color scheme.

### Adding Locations
Update the `campusLocations` list in `lib/data/campus_data.dart`.

### Modifying Routes
Update `lib/config/app_routes.dart` to add or modify navigation routes.

## Known Limitations

- Map markers are simulated and not using actual maps library
- Location coordinates are percentages (0-100) for canvas positioning
- Live tracking is simulated for demonstration

## Future Enhancements

- [ ] Integration with real map libraries (Google Maps, Mapbox)
- [ ] Real GPS location tracking
- [ ] Push notifications for campus events
- [ ] Backend API integration
- [ ] User authentication
- [ ] Offline support with local caching
- [ ] Dark theme support
- [ ] Multi-language support

## Bug Reports and Feedback

If you encounter any issues or have suggestions for improvements, please document them for future development.

## License

This project is part of Laguna State Polytechnic University's campus navigation initiative.

---

**Built with Flutter & ❤️**

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
