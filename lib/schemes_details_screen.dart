import 'package:flutter/material.dart';

class SchemeDetailsScreen extends StatelessWidget {
  const SchemeDetailsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    const mainTextColor = Color(0xFF23272E);
    const descTextColor = Color(0xFF697089);

    return Scaffold(
      backgroundColor: const Color(0xFFF6FAFF),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: Colors.white,
                      child: IconButton(
                        icon: const Icon(Icons.arrow_back, color: mainTextColor),
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                    ),
                    const Spacer(),
                  ],
                ),
                const SizedBox(height: 14),
                const Text(
                  'Scheme Details',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 22,
                    color: Color(0xFF23272E),
                  ),
                ),
                const SizedBox(height: 28),
                Container(
                  width: 325,
                  height: 265,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFAD7B6),
                    borderRadius: BorderRadius.circular(20),
                    // Add your image asset or network image under image property if available
                  ),
                  // Replace this Icon with your image asset inside if desired
                  child: const Center(
                    child: Icon(
                      Icons.agriculture,
                      size: 90,
                      color: Color(0xFFD2BBA4),
                    ),
                  ),
                ),
                const SizedBox(height: 36),
                const Text(
                  'Pradhan Mantri Kisan Samman Nidhi',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w900,
                    color: mainTextColor,
                  ),
                ),
                const SizedBox(height: 28),
                const Text(
                  'An initiative by the Government of India to provide income support to small and marginal farmers. Eligible farmers receive an annual amount of ₹6,000 in three installments.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 18,
                    color: descTextColor,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 28),
                SizedBox(
                  width: double.infinity,
                  height: 58,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.zero,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                      backgroundColor: Colors.transparent,
                      elevation: 0,
                    ),
                    onPressed: () {
                      // TODO: Add play audio/video functionality
                    },
                    child: Ink(
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF5B7FFF), Color(0xFF7F56D9)],
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                        ),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Container(
                        alignment: Alignment.center,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            Icon(Icons.play_circle_fill, color: Colors.white, size: 24),
                            SizedBox(width: 12),
                            Text(
                              'Play Video',
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 22,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  height: 58,
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.description, color: Colors.white, size: 24),
                    label: const Text(
                      'Generate Summary',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 22,
                        color: Colors.white,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF4CC87C),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                      elevation: 0,
                    ),
                    onPressed: () {
                      // TODO: Add generate summary functionality
                    },
                  ),
                ),
                const SizedBox(height: 34),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
