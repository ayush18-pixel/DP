import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    const bgColor = Color(0xFF191526);
    const cardColor = Color(0xFF241B39);
    const accentPurple = Color(0xFF9D58FF);

    return Scaffold(
      backgroundColor: bgColor,
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: bgColor,
        selectedItemColor: accentPurple,
        unselectedItemColor: Colors.white.withOpacity(0.66),
        currentIndex: 4,
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined), label: 'Home'),
          BottomNavigationBarItem(
              icon: Icon(Icons.grid_view_outlined), label: 'Schemes'),
          BottomNavigationBarItem(
              icon: Icon(Icons.notifications_outlined), label: 'Notifications'),
          BottomNavigationBarItem(
              icon: Icon(Icons.smart_toy_outlined), label: 'Chatbot'),
          BottomNavigationBarItem(
              icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Top Bar
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                    const Spacer(),
                    const Text(
                      'Profile',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                        fontSize: 22,
                        letterSpacing: 0.1,
                      ),
                    ),
                    const Spacer(),
                  ],
                ),
              ),
              // Profile Picture, Name, Edit
              Center(
                child: Stack(
                  children: [
                    CircleAvatar(
                      radius: 65,
                      backgroundColor: Colors.white24,
                      backgroundImage: AssetImage('assets/user_avatar.png'), // Replace with your asset
                    ),
                    Positioned(
                      bottom: 4,
                      right: 6,
                      child: CircleAvatar(
                        radius: 21,
                        backgroundColor: accentPurple,
                        child: Icon(Icons.edit, color: Colors.white, size: 22),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                "Sophia Clark",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                  fontSize: 26,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                "sophia.clark@email.com",
                style: TextStyle(
                  color: Color(0xFFB6B2C3),
                  fontSize: 17,
                  fontWeight: FontWeight.w400,
                  letterSpacing: 0.1,
                ),
              ),
              const SizedBox(height: 24),
              // Personal Information
              sectionTitle("Personal Information"),
              infoCard(
                  context,
                  cardColor,
                  Icons.phone,
                  "Phone Number",
                  "+1 (555) 123-4567"),
              Divider(color: cardColor, height: 2, thickness: 2),
              infoCard(
                  context,
                  cardColor,
                  Icons.location_pin,
                  "Address",
                  "123 Main Street, Anytown, USA"),
              const SizedBox(height: 24),
              // App Settings
              sectionTitle("App Settings"),
              settingsCard(
                  context, cardColor, Icons.language, "Language", "English"),
              Divider(color: cardColor, height: 2, thickness: 2),
              notificationSwitchCard(context, cardColor, accentPurple),
              const SizedBox(height: 34),
              // Logout Button
              GestureDetector(
                onTap: () {
                  // TODO: Handle logout
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Icon(Icons.logout, color: Color(0xFFFF4A4A), size: 23),
                    SizedBox(width: 7),
                    Text(
                      'Log Out',
                      style: TextStyle(
                        color: Color(0xFFFF4A4A),
                        fontWeight: FontWeight.w700,
                        fontSize: 19,
                        letterSpacing: 0.3,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),
            ],
          ),
        ),
      ),
    );
  }

  Widget sectionTitle(String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w700,
            fontSize: 19,
          ),
        ),
      ),
    );
  }

  Widget infoCard(BuildContext context, Color color, IconData icon, String title, String subtitle) {
    return Container(
      width: double.infinity,
      color: color,
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 19),
      child: Row(
        children: [
          Container(
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(13),
            ),
            width: 38,
            height: 38,
            child: Icon(icon, color: Colors.white, size: 22),
          ),
          const SizedBox(width: 17),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 17,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: Color(0xFFB6B2C3),
                    fontWeight: FontWeight.w400,
                    fontSize: 15.5,
                  ),
                ),
              ],
            ),
          ),
          Icon(Icons.arrow_forward_ios, size: 18, color: Colors.white70),
        ],
      ),
    );
  }

  Widget settingsCard(
      BuildContext context, Color color, IconData icon, String title, String option) {
    return Container(
      width: double.infinity,
      color: color,
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 19),
      child: Row(
        children: [
          Container(
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(13),
            ),
            width: 38,
            height: 38,
            child: Icon(icon, color: Colors.white, size: 21),
          ),
          const SizedBox(width: 17),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 17,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  option,
                  style: const TextStyle(
                    color: Color(0xFFB6B2C3),
                    fontWeight: FontWeight.w400,
                    fontSize: 15.5,
                  ),
                ),
              ],
            ),
          ),
          Icon(Icons.arrow_forward_ios, size: 18, color: Colors.white70),
        ],
      ),
    );
  }

  Widget notificationSwitchCard(BuildContext context, Color color, Color activeColor) {
    return Container(
      width: double.infinity,
      color: color,
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 19),
      child: Row(
        children: [
          Container(
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(13),
            ),
            width: 38,
            height: 38,
            child: const Icon(Icons.notifications_active_outlined, color: Colors.white, size: 22),
          ),
          const SizedBox(width: 17),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  "Notifications",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 17,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  "On",
                  style: TextStyle(
                    color: Color(0xFFB6B2C3),
                    fontWeight: FontWeight.w400,
                    fontSize: 15.5,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: true,
            onChanged: (val) {},
            activeColor: activeColor,
          ),
        ],
      ),
    );
  }
}
