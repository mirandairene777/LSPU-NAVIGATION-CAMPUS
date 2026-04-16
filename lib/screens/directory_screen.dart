import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../config/app_theme.dart';

class DirectoryScreen extends StatelessWidget {
  const DirectoryScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 900;

    return SingleChildScrollView(
      child: Column(
        children: [
          // Header
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppTheme.accentGreen,
                  const Color(0xFF34D399),
                ],
              ),
            ),
            padding: EdgeInsets.all(isMobile ? 24 : 48),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Campus Directory',
                  style: GoogleFonts.inter(
                    color: Colors.white,
                    fontSize: isMobile ? 28 : 40,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Find offices, departments, and contact information',
                  style: GoogleFonts.inter(
                    color: Colors.white.withOpacity(0.9),
                    fontSize: isMobile ? 14 : 16,
                  ),
                ),
              ],
            ),
          ),
          // Content
          Padding(
            padding: EdgeInsets.all(isMobile ? 16 : 32),
            child: Column(
              children: [
                // Search
                TextField(
                  decoration: InputDecoration(
                    hintText: 'Search departments, offices...',
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Color(0xFFE0E7FF)),
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                // Directory items
                GridView.count(
                  crossAxisCount: isMobile ? 1 : 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  children: [
                    _DirectoryCard(
                      title: 'Academic Affairs',
                      department: 'Main Building, Room 101',
                      contact: '(049) 501-0840',
                      email: 'academics@lspu.edu.ph',
                      icon: Icons.school,
                      color: AppTheme.primaryBlue,
                    ),
                    _DirectoryCard(
                      title: 'Student Services',
                      department: 'Student Center, 2nd Floor',
                      contact: '(049) 501-0841',
                      email: 'students@lspu.edu.ph',
                      icon: Icons.people,
                      color: AppTheme.accentPink,
                    ),
                    _DirectoryCard(
                      title: 'Admissions',
                      department: 'Main Building, Ground Floor',
                      contact: '(049) 501-0842',
                      email: 'admissions@lspu.edu.ph',
                      icon: Icons.assignment,
                      color: AppTheme.accentOrange,
                    ),
                    _DirectoryCard(
                      title: 'Finance & Accounting',
                      department: 'Main Building, Room 201',
                      contact: '(049) 501-0843',
                      email: 'finance@lspu.edu.ph',
                      icon: Icons.account_balance,
                      color: AppTheme.accentGreen,
                    ),
                    _DirectoryCard(
                      title: 'Library Services',
                      department: 'Main Library Building',
                      contact: '(049) 501-0844',
                      email: 'library@lspu.edu.ph',
                      icon: Icons.library_books,
                      color: AppTheme.primaryPurple,
                    ),
                    _DirectoryCard(
                      title: 'IT Support',
                      department: 'Tech Center, 3rd Floor',
                      contact: '(049) 501-0845',
                      email: 'itsupport@lspu.edu.ph',
                      icon: Icons.computer,
                      color: AppTheme.accentCyan,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DirectoryCard extends StatelessWidget {
  final String title;
  final String department;
  final String contact;
  final String email;
  final IconData icon;
  final Color color;

  const _DirectoryCard({
    required this.title,
    required this.department,
    required this.contact,
    required this.email,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: color.withOpacity(0.2), width: 1),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: GoogleFonts.inter(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              department,
              style: GoogleFonts.inter(
                fontSize: 12,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 16),
            _InfoRow(
              icon: Icons.phone,
              text: contact,
              color: color,
            ),
            const SizedBox(height: 8),
            _InfoRow(
              icon: Icons.email,
              text: email,
              color: color,
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: color,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: () {},
                child: Text(
                  'Contact',
                  style: GoogleFonts.inter(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String text;
  final Color color;

  const _InfoRow({
    required this.icon,
    required this.text,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 16, color: color),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: GoogleFonts.inter(
              fontSize: 12,
              color: Colors.grey[700],
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
