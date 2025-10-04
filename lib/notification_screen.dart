import 'package:flutter/material.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: 2,
        selectedItemColor: Color(0xFF6E43CF),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.grid_view_outlined), label: 'Schemes'),
          BottomNavigationBarItem(icon: Icon(Icons.notifications_outlined), label: 'Notifications'),
          BottomNavigationBarItem(icon: Icon(Icons.smart_toy_outlined), label: 'Chatbot'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.white,
                    child: IconButton(
                      icon: const Icon(Icons.arrow_back, color: Color(0xFF23272E)),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ),
                  const Spacer(),
                  const Text(
                    "Notifications",
                    style: TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: 22,
                      color: Color(0xFF23272E),
                    ),
                  ),
                  const Spacer(),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(vertical: 8),
                children: [
                  NotificationCard(
                    background: Color(0xFFF4ECFF),
                    icon: Icons.campaign_rounded,
                    iconColor: Color(0xFFAF5FFF),
                    newDot: true,
                    title: "New Scheme Alert",
                    message: "A new scheme \"Pradhan Mantri Kisan Samman Nidhi\" has been added.",
                    time: "10:30 AM",
                  ),
                  NotificationCard(
                    background: Color(0xFFF0F7FE),
                    icon: Icons.update,
                    iconColor: Color(0xFF5795F6),
                    title: "Scheme Update",
                    message: "Eligibility criteria for \"Mudra Yojana\" has been updated.",
                    time: "Yesterday",
                  ),
                  NotificationCard(
                    background: Color(0xFFE6FAF2),
                    icon: Icons.mark_email_read_outlined,
                    iconColor: Color(0xFF26B16C),
                    title: "Personalized Message",
                    message: "Your application for \"Atal Pension Yojana\" has been approved.",
                    time: "2 days ago",
                  ),
                  NotificationCard(
                    background: Color(0xFFF0F7FE),
                    icon: Icons.update,
                    iconColor: Color(0xFF5795F6),
                    title: "Scheme Update",
                    message: "The last date for \"Sukanya Samriddhi Yojana\" has been extended.",
                    time: "3 days ago",
                  ),
                  NotificationCard(
                    background: Color(0xFFF4ECFF),
                    icon: Icons.campaign_rounded,
                    iconColor: Color(0xFFAF5FFF),
                    title: "New Scheme Alert",
                    message: "\"Ayushman Bharat\" is now available in your region.",
                    time: "4 days ago",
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

class NotificationCard extends StatelessWidget {
  final Color background;
  final IconData icon;
  final Color iconColor;
  final String title;
  final String message;
  final String time;
  final bool newDot;

  const NotificationCard({
    Key? key,
    required this.background,
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.message,
    required this.time,
    this.newDot = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 18, vertical: 7),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 12,
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: background,
                  shape: BoxShape.circle,
                ),
                width: 48,
                height: 48,
                child: Icon(icon, size: 30, color: iconColor),
              ),
              if (newDot)
                Positioned(
                  top: 8,
                  right: 2,
                  child: Container(
                    width: 9,
                    height: 9,
                    decoration: BoxDecoration(
                      color: Color(0xFFAF5FFF),
                      border: Border.all(color: Colors.white, width: 1.2),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 17,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  message,
                  style: TextStyle(
                    color: Color(0xFF687179),
                    fontSize: 14.5,
                  ),
                ),
                const SizedBox(height: 7),
                Text(
                  time,
                  style: TextStyle(
                    color: Color(0xFFAF5FFF),
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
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
