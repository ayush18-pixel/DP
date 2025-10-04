import 'package:flutter/material.dart';
import 'package:yojana_hub/notification_screen.dart';

// import your other screens
import 'package:yojana_hub/chatbot_screen.dart';
import 'package:yojana_hub/profile_screen.dart';
import 'package:yojana_hub/schemes_details_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Define colors
    const categoryColors = [
      Color(0xFF43C269), // Agriculture
      Color(0xFF538EF4), // Education
      Color(0xFFF25D5D), // Healthcare
      Color(0xFFF9C94D), // Housing
      Color(0xFF9D58FF), // Social Welfare
    ];

    const trendingColors = [
      Color(0xFFF4FFF7), // Agriculture
      Color(0xFFF4F7FF), // Education
      Color(0xFFFFF5F5), // Healthcare
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF6FAFF),
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: 1,
        onTap: (index) {
          if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const SchemeDetailsScreen()),
            );
          } else if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ChatbotScreen()),
            );
          } else if (index == 3) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ProfileScreen()),
            );
          }
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.grid_view_outlined),
            label: 'Schemes',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.chat_bubble_outline),
            label: 'Chatbot',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Explore Schemes',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                    Stack(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.notifications_none, size: 28),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => NotificationScreen()),
                            );
                          },
                        ),
                        Positioned(
                          top: 14,
                          right: 16,
                          child: Container(
                            width: 8,
                            height: 8,
                            decoration: const BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                // Search Bar
                Container(
                  height: 52,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(26),
                  ),
                  child: Row(
                    children: const [
                      SizedBox(width: 18),
                      Icon(Icons.search, color: Color(0xFFB7B7B7)),
                      SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          decoration: InputDecoration(
                            border: InputBorder.none,
                            hintText: 'Search for schemes...',
                            hintStyle: TextStyle(
                              color: Color(0xFFB7B7B7),
                              fontSize: 17,
                            ),
                            isDense: true,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                // Categories Title
                const Text(
                  'Categories',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 16),
                // Categories Grid
                Row(
                  children: [
                    Expanded(
                      child: CategoryCard(
                        color: categoryColors[0],
                        icon: Icons.agriculture,
                        title: 'Agriculture',
                        subtitle: 'Farming & Rural',
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: CategoryCard(
                        color: categoryColors[1],
                        icon: Icons.school,
                        title: 'Education',
                        subtitle: 'Skills & Learning',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: CategoryCard(
                        color: categoryColors[2],
                        icon: Icons.health_and_safety,
                        title: 'Healthcare',
                        subtitle: 'Medical Aid',
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: CategoryCard(
                        color: categoryColors[3],
                        icon: Icons.house,
                        title: 'Housing',
                        subtitle: 'Shelter & Finance',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                CategoryCard(
                  color: categoryColors[4],
                  icon: Icons.groups,
                  title: 'Social Welfare',
                  subtitle: 'Support for all',
                  wide: true,
                ),
                const SizedBox(height: 22),
                // Trending Schemes
                const Text(
                  'Trending Schemes',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 12),
                TrendingSchemeCard(
                  color: trendingColors[0],
                  icon: Icons.agriculture,
                  scheme: 'Pradhan Mantri Kisan Samman Nidhi',
                  desc: 'Direct income support for small and marginal farmers.',
                  tag: 'Agriculture',
                  tagColor: categoryColors[0],
                ),
                const SizedBox(height: 10),
                TrendingSchemeCard(
                  color: trendingColors[1],
                  icon: Icons.school,
                  scheme: 'National Scholarship Portal',
                  desc: 'A one-stop platform for various scholarship schemes.',
                  tag: 'Education',
                  tagColor: categoryColors[1],
                ),
                const SizedBox(height: 10),
                TrendingSchemeCard(
                  color: trendingColors[2],
                  icon: Icons.health_and_safety,
                  scheme: 'Ayushman Bharat Pradhan Mantri Jan Arogya Yojana',
                  desc: 'Health insurance coverage for low-income families.',
                  tag: 'Healthcare',
                  tagColor: categoryColors[2],
                ),
                const SizedBox(height: 22),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Category Card Widget
class CategoryCard extends StatelessWidget {
  final Color color;
  final IconData icon;
  final String title;
  final String subtitle;
  final bool wide;

  const CategoryCard({
    Key? key,
    required this.color,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.wide = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: wide ? 60 : 100,
      width: wide ? double.infinity : null,
      child: Card(
        color: color,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: wide ? 10 : 16, horizontal: 18),
          child: Row(
            mainAxisAlignment:
            wide ? MainAxisAlignment.center : MainAxisAlignment.start,
            children: [
              Icon(icon, size: 34, color: Colors.white),
              const SizedBox(width: 14),
              Column(
                crossAxisAlignment:
                wide ? CrossAxisAlignment.center : CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      fontSize: 18,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.8),
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Trending Scheme Card Widget
class TrendingSchemeCard extends StatelessWidget {
  final Color color;
  final IconData icon;
  final String scheme;
  final String desc;
  final String tag;
  final Color tagColor;

  const TrendingSchemeCard({
    Key? key,
    required this.color,
    required this.icon,
    required this.scheme,
    required this.desc,
    required this.tag,
    required this.tagColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      color: color,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 18.0, horizontal: 16.0),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: tagColor.withOpacity(0.12),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: tagColor, size: 27),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    scheme,
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    desc,
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.black.withOpacity(0.58),
                    ),
                  ),
                  const SizedBox(height: 7),
                  Container(
                    padding:
                    const EdgeInsets.symmetric(vertical: 3, horizontal: 12),
                    decoration: BoxDecoration(
                      color: tagColor.withOpacity(0.13),
                      borderRadius: BorderRadius.circular(22),
                    ),
                    child: Text(
                      tag,
                      style: TextStyle(
                        color: tagColor,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
