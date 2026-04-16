import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../config/app_theme.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({Key? key}) : super(key: key);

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
                  AppTheme.accentCyan,
                  const Color(0xFF22D3EE),
                ],
              ),
            ),
            padding: EdgeInsets.all(isMobile ? 24 : 48),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'About LSPU',
                  style: GoogleFonts.inter(
                    color: Colors.white,
                    fontSize: isMobile ? 28 : 40,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Laguna State Polytechnic University',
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
            padding: EdgeInsets.all(isMobile ? 16 : 48),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _Section(
                  title: 'Who We Are',
                  content:
                      'Laguna State Polytechnic University (LSPU) is a leading institution of higher education in the Philippines, committed to providing quality education and fostering innovation in various fields of study.',
                ),
                const SizedBox(height: 32),
                _Section(
                  title: 'Our Mission',
                  content:
                      'To provide accessible, quality education that empowers learners with knowledge, skills, and values necessary for sustainable development and societal progress.',
                ),
                const SizedBox(height: 32),
                _Section(
                  title: 'Our Vision',
                  content:
                      'To be a leading technological university recognized for excellence in teaching, research, and community engagement.',
                ),
                const SizedBox(height: 32),
                _Section(
                  title: 'Core Values',
                  content: '',
                ),
                const SizedBox(height: 16),
                GridView.count(
                  crossAxisCount: isMobile ? 2 : 4,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  children: [
                    _ValueCard(
                      title: 'Excellence',
                      icon: Icons.star,
                      color: AppTheme.accentYellow,
                    ),
                    _ValueCard(
                      title: 'Integrity',
                      icon: Icons.shield,
                      color: AppTheme.accentGreen,
                    ),
                    _ValueCard(
                      title: 'Innovation',
                      icon: Icons.lightbulb,
                      color: AppTheme.primaryBlue,
                    ),
                    _ValueCard(
                      title: 'Community',
                      icon: Icons.people,
                      color: AppTheme.primaryPurple,
                    ),
                  ],
                ),
                const SizedBox(height: 32),
                _Section(
                  title: 'Campus Highlights',
                  content: '',
                ),
                const SizedBox(height: 16),
                _HighlightItem(
                  icon: Icons.school,
                  title: '10+ Colleges',
                  subtitle: 'Diverse academic programs',
                ),
                const SizedBox(height: 12),
                _HighlightItem(
                  icon: Icons.people,
                  title: '10,000+ Students',
                  subtitle: 'From across the Philippines',
                ),
                const SizedBox(height: 12),
                _HighlightItem(
                  icon: Icons.library_books,
                  title: 'Advanced Facilities',
                  subtitle: 'Modern labs and libraries',
                ),
                const SizedBox(height: 12),
                _HighlightItem(
                  icon: Icons.public,
                  title: 'Global Network',
                  subtitle: 'International partnerships',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  final String title;
  final String content;

  const _Section({
    required this.title,
    required this.content,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.inter(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        if (content.isNotEmpty) ...[
          const SizedBox(height: 12),
          Text(
            content,
            style: GoogleFonts.inter(
              fontSize: 14,
              color: Colors.grey[700],
              height: 1.6,
            ),
          ),
        ],
      ],
    );
  }
}

class _ValueCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;

  const _ValueCard({
    required this.title,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 32, color: color),
            const SizedBox(height: 12),
            Text(
              title,
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HighlightItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _HighlightItem({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, size: 28, color: AppTheme.primaryBlue),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  subtitle,
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
