import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class StudentHomeScreen extends StatelessWidget {
  const StudentHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tiles = [
      {'title': 'Join Class', 'icon': Icons.video_camera_front, 'onTap': () {}},
      {'title': 'Submit Assignment', 'icon': Icons.assignment_turned_in, 'onTap': () {}},
      {'title': 'View Attendance', 'icon': Icons.fact_check, 'onTap': () {}},
      {'title': 'Pay Fees', 'icon': Icons.payment, 'onTap': () {}},
      {'title': 'Raise Query', 'icon': Icons.help_center, 'onTap': () {}},
      {'title': 'View Calendar', 'icon': Icons.calendar_month, 'onTap': () {}},
      {'title': 'Progress Report', 'icon': Icons.insights, 'onTap': () {}},
      {'title': 'Report Card', 'icon': Icons.file_copy, 'onTap': () {}},
      {'title': 'Chat with Teacher', 'icon': Icons.chat_bubble_outline, 'onTap': () {}},
    ];

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(20, 50, 20, 20),
              decoration: const BoxDecoration(
                color: Colors.blueAccent,
                borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
              ),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 28,
                    backgroundImage: AssetImage('assets/student_avatar.png'), // Optional image
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Welcome back,',
                        style: GoogleFonts.manrope(fontSize: 16, color: Colors.white70),
                      ),
                      Text(
                        'Aryan Juneja',
                        style: GoogleFonts.manrope(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // News + Upcoming
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  buildInfoCard(
                    title: 'Latest News',
                    icon: Icons.campaign,
                    color: Colors.deepPurple,
                    message: 'Annual function is on 10th Aug.\nLibrary week starts 12th Aug.',
                  ),
                  const SizedBox(height: 12),
                  buildInfoCard(
                    title: 'Upcoming Exams',
                    icon: Icons.access_alarm,
                    color: Colors.orange,
                    message: 'English: 14th Aug\nScience: 17th Aug',
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Action Tiles
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GridView.count(
                crossAxisCount: 3,
                shrinkWrap: true,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                physics: const NeverScrollableScrollPhysics(),
                children: tiles.map((tile) {
                  return buildTile(
                    title: tile['title'] as String,
                    icon: tile['icon'] as IconData,
                    onTap: tile['onTap'] as VoidCallback,
                  );
                }).toList(),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // Grid Tile
  Widget buildTile({
    required String title,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.blueAccent.withOpacity(0.08),
              blurRadius: 8,
              offset: const Offset(2, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 30, color: Colors.blueAccent),
            const SizedBox(height: 10),
            Text(
              title,
              textAlign: TextAlign.center,
              style: GoogleFonts.manrope(fontSize: 12, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }

  // Info Card
  Widget buildInfoCard({
    required String title,
    required IconData icon,
    required Color color,
    required String message,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        border: Border.all(color: color.withOpacity(0.2)),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: GoogleFonts.manrope(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: color,
                    )),
                const SizedBox(height: 4),
                Text(
                  message,
                  style: GoogleFonts.manrope(fontSize: 12, color: Colors.black87),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
