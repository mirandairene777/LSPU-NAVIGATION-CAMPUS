import 'package:go_router/go_router.dart';
import '../screens/home_screen.dart';
import '../screens/map_screen.dart';
import '../screens/programs_screen.dart';
import '../screens/directory_screen.dart';
import '../screens/about_screen.dart';
import '../screens/auth_screen.dart';
import '../widgets/layout.dart';
import '../services/firebase_service.dart';

final _firebaseService = FirebaseService();

final GoRouter router = GoRouter(
  initialLocation: '/auth',
  redirect: (context, state) {
    final isAuthenticated = _firebaseService.isAuthenticated;
    final isAuthRoute = state.matchedLocation == '/auth';

    // Redirect to auth if not authenticated
    if (!isAuthenticated && !isAuthRoute) {
      return '/auth';
    }

    // Redirect to home if already authenticated and trying to access auth
    if (isAuthenticated && isAuthRoute) {
      return '/';
    }

    return null;
  },
  routes: [
    GoRoute(
      path: '/auth',
      builder: (context, state) => const AuthScreen(),
    ),
    ShellRoute(
      builder: (context, state, child) => Layout(child: child),
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const HomeScreen(),
        ),
        GoRoute(
          path: '/map',
          builder: (context, state) => const MapScreen(),
        ),
        GoRoute(
          path: '/programs',
          builder: (context, state) => const ProgramsScreen(),
        ),
        GoRoute(
          path: '/directory',
          builder: (context, state) => const DirectoryScreen(),
        ),
        GoRoute(
          path: '/about',
          builder: (context, state) => const AboutScreen(),
        ),
      ],
    ),
  ],
);
