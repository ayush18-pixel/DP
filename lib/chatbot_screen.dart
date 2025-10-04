import 'package:flutter/material.dart';

class ChatbotScreen extends StatelessWidget {
  const ChatbotScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final Color botGreen = Color(0xFF26B16C);
    final Color botGreenDark = Color(0xFF157B47);
    final Color lightGreen = Color(0xFFE7FFF0);
    final Color bubbleGreen = Color(0xFF57E09E);
    final Gradient greenGradient = LinearGradient(
      colors: [Color(0xFF57E09E), Color(0xFF26B16C)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    );

    return Scaffold(
      backgroundColor: lightGreen,
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        currentIndex: 2,
        selectedItemColor: botGreen,
        items: const [
          BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              label: "Home"),
          BottomNavigationBarItem(
              icon: Icon(Icons.grid_view_outlined),
              label: "Schemes"),
          BottomNavigationBarItem(
              icon: Icon(Icons.smart_toy_outlined),
              label: "Chatbot"),
          BottomNavigationBarItem(
              icon: Icon(Icons.notifications_outlined),
              label: "Notifications"),
          BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              label: "Profile"),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Top bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 8),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.white,
                    child: IconButton(
                      icon: Icon(Icons.arrow_back, color: botGreenDark),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ),
                  const Spacer(),
                  const Text(
                    "Chatbot",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 0.1,
                    ),
                  ),
                  const Spacer(),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  // Bot greeting
                  ChatBubble(
                    gradient: greenGradient,
                    avatar: Icons.smart_toy_outlined,
                    botName: "GovBot",
                    text: "Hello! How can I help you today?",
                    isBot: true,
                  ),
                  // User question
                  ChatBubble(
                    avatar: null,
                    botName: "You",
                    text: "Tell me more about the Pradhan Mantri Kisan Samman Nidhi (PM-KISAN) scheme.",
                    isBot: false,
                  ),
                  // Bot answer
                  ChatBubble(
                    gradient: greenGradient,
                    avatar: Icons.smart_toy_outlined,
                    botName: "GovBot",
                    text:
                    "The PM-KISAN scheme provides income support to small and marginal farmers. Eligible farmers receive ₹6,000 per year in three equal installments of ₹2,000 each. This scheme aims to supplement the financial needs of farmers in procuring various inputs to ensure proper crop health and yields.",
                    isBot: true,
                  ),
                  // User follow-up
                  ChatBubble(
                    avatar: null,
                    botName: "You",
                    text: "What are the eligibility criteria?",
                    isBot: false,
                  ),
                ],
              ),
            ),
            // Input bar
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
              color: Colors.transparent,
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Ask a follow-up question...',
                        hintStyle: TextStyle(color: botGreenDark.withOpacity(0.7), fontSize: 17),
                        contentPadding: const EdgeInsets.symmetric(vertical: 14, horizontal: 18),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(26),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    decoration: BoxDecoration(
                      gradient: greenGradient,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: IconButton(
                      icon: Icon(Icons.send, color: Colors.white),
                      onPressed: () {},
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Chat bubble widget with greenish style
class ChatBubble extends StatelessWidget {
  final Gradient? gradient;
  final IconData? avatar;
  final String botName;
  final String text;
  final bool isBot;

  const ChatBubble({
    Key? key,
    this.gradient,
    this.avatar,
    required this.botName,
    required this.text,
    required this.isBot,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final Color textColor = isBot ? Colors.white : Color(0xFF23272E);

    return Padding(
      padding: EdgeInsets.only(
        top: 16,
        left: isBot ? 10 : 80,
        right: isBot ? 80 : 10,
        bottom: 0,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isBot && avatar != null)
            CircleAvatar(
              backgroundColor: Color(0xFF57E09E),
              child: Icon(avatar, color: Colors.white),
            ),
          if (isBot && avatar != null)
            const SizedBox(width: 9),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  botName,
                  style: TextStyle(
                    color: isBot ? Color(0xFF157B47) : Color(0xFF23272E),
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 6),
                Container(
                  padding: EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: Color(0xFF26B16C).withOpacity(0.07),
                        blurRadius: 18,
                        spreadRadius: 1,
                        offset: Offset(0, 6),
                      ),
                    ],
                    borderRadius: BorderRadius.circular(18),
                    color: gradient == null ? Colors.white : null,
                    gradient: gradient,
                  ),
                  child: Text(
                    text,
                    style: TextStyle(fontSize: 16, color: textColor),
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
