import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../config/app_theme.dart';
import '../services/firebase_service.dart';

class Layout extends StatefulWidget {
  final Widget child;

  const Layout({super.key, required this.child});

  @override
  State<Layout> createState() => _LayoutState();
}

class _LayoutState extends State<Layout> {
  int _selectedIndex = 0;
  final _firebaseService = FirebaseService();

  void _navigateTo(int index, String path) {
    setState(() => _selectedIndex = index);
    context.go(path);
  }

  void _logout() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Sign Out'),
        content: const Text('Are you sure you want to sign out?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              await _firebaseService.signOut();
              if (mounted) {
                context.go('/auth');
              }
            },
            child: const Text('Sign Out'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 900;
    final user = _firebaseService.currentUser;

    if (isMobile) {
      return Scaffold(
        appBar: AppBar(
          title: Text(
            'LSPU Navigator',
            style: GoogleFonts.inter(fontWeight: FontWeight.bold),
          ),
          backgroundColor: AppTheme.primaryBlue,
          foregroundColor: Colors.white,
          elevation: 0,
          actions: [
            PopupMenuButton(
              itemBuilder: (context) => [
                PopupMenuItem(
                  child: const Text('Profile'),
                  onTap: () {},
                ),
                PopupMenuItem(
                  child: const Text('Settings'),
                  onTap: () {},
                ),
                const PopupMenuDivider(),
                PopupMenuItem(
                  child: const Text('Sign Out'),
                  onTap: _logout,
                ),
              ],
            ),
          ],
        ),
        body: widget.child,
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _selectedIndex,
          type: BottomNavigationBarType.shifting,
          items: [
            BottomNavigationBarItem(
              icon: const Icon(Icons.home),
              label: 'Home',
              backgroundColor: AppTheme.primaryBlue,
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.map),
              label: 'Map',
              backgroundColor: AppTheme.primaryPurple,
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.school),
              label: 'Programs',
              backgroundColor: AppTheme.accentOrange,
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.business),
              label: 'Directory',
              backgroundColor: AppTheme.accentGreen,
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.info),
              label: 'About',
              backgroundColor: AppTheme.accentCyan,
            ),
          ],
          onTap: (index) {
            switch (index) {
              case 0:
                _navigateTo(0, '/');
                break;
              case 1:
                _navigateTo(1, '/map');
                break;
              case 2:
                _navigateTo(2, '/programs');
                break;
              case 3:
                _navigateTo(3, '/directory');
                break;
              case 4:
                _navigateTo(4, '/about');
                break;
            }
          },
        ),
      );
    }

    // Desktop layout with side navigation
    return Scaffold(
      body: Row(
        children: [
          // Navigation Sidebar
          NavigationRail(
            selectedIndex: _selectedIndex,
            extended: MediaQuery.of(context).size.width > 1200,
            destinations: const [
              NavigationRailDestination(
                icon: Icon(Icons.home),
                label: Text('Home'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.map),
                label: Text('Map'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.school),
                label: Text('Programs'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.business),
                label: Text('Directory'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.info),
                label: Text('About'),
              ),
            ],
            onDestinationSelected: (int index) {
              switch (index) {
                case 0:
                  _navigateTo(0, '/');
                  break;
                case 1:
                  _navigateTo(1, '/map');
                  break;
                case 2:
                  _navigateTo(2, '/programs');
                  break;
                case 3:
                  _navigateTo(3, '/directory');
                  break;
                case 4:
                  _navigateTo(4, '/about');
                  break;
              }
            },
          ),
          // Main content
          Expanded(
            child: Column(
              children: [
                // Top header with user info
                Container(
                  color: AppTheme.primaryBlue,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'LSPU Navigator',
                            style: GoogleFonts.inter(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            'Navigate your campus',
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          if (user != null)
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  user.displayName ?? 'Student',
                                  style: GoogleFonts.inter(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                                Text(
                                  user.email ?? '',
                                  style: GoogleFonts.inter(
                                    fontSize: 11,
                                    color: Colors.white70,
                                  ),
                                ),
                              ],
                            ),
                          const SizedBox(width: 16),
                          PopupMenuButton(
                            itemBuilder: (context) => [
                              PopupMenuItem(
                                child: const Text('Profile'),
                                onTap: () {},
                              ),
                              PopupMenuItem(
                                child: const Text('Settings'),
                                onTap: () {},
                              ),
                              const PopupMenuDivider(),
                              PopupMenuItem(
                                child: const Text('Sign Out'),
                                onTap: _logout,
                              ),
                            ],
                            child: CircleAvatar(
                              backgroundColor: Colors.white24,
                              child: Text(
                                (user?.displayName ?? 'S')[0].toUpperCase(),
                                style: GoogleFonts.inter(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                // Main content
                Expanded(child: widget.child),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
