import 'package:flutter/material.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:badges/badges.dart' as badges;

class TeacherHomeScreen extends StatefulWidget {
  const TeacherHomeScreen({super.key});

  @override
  State<TeacherHomeScreen> createState() => _TeacherHomeScreenState();
}

class _TeacherHomeScreenState extends State<TeacherHomeScreen> {
  int notificationCount = 2;

  final List<Map<String, dynamic>> tiles = [
    {'title': 'Mark Attendance', 'icon': Icons.fact_check, 'onTap': () {}},
    {'title': 'Assignments', 'icon': Icons.assignment, 'onTap': () {}},
    {'title': 'Schedule Class', 'icon': Icons.schedule, 'onTap': () {}},
    {'title': 'Grade Students', 'icon': Icons.grade, 'onTap': () {}},
    {'title': 'Study Material', 'icon': Icons.upload_file, 'onTap': () {}},
    {'title': 'Class Calendar', 'icon': Icons.calendar_today, 'onTap': () {}},
    {'title': 'Student Queries', 'icon': Icons.chat, 'onTap': () {}},
    {'title': 'Broadcast Message', 'icon': Icons.campaign, 'onTap': () {}},
    {'title': 'Performance Reports', 'icon': Icons.bar_chart, 'onTap': () {}},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: Colors.indigo,
        title: const Text("Teacher Dashboard"),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: badges.Badge(
              position: badges.BadgePosition.topEnd(top: 4, end: -4),
              badgeContent: Text(
                '$notificationCount',
                style: const TextStyle(color: Colors.white, fontSize: 10),
              ),
              child: IconButton(
                icon: const Icon(Icons.notifications),
                onPressed: () {
                  setState(() {
                    notificationCount = 0;
                  });
                  // Navigate to Notification screen
                },
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            buildGreeting(),
            const SizedBox(height: 20),
            buildAnnouncementsCard(),
            const SizedBox(height: 20),
            buildUpcomingClassesCard(),
            const SizedBox(height: 20),
            GridView.count(
              crossAxisCount: 3,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: tiles.map((tile) {
                return buildTile(
                  title: tile['title'],
                  icon: tile['icon'],
                  onTap: tile['onTap'],
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildGreeting() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.indigo.shade50,
        border: Border.all(color: Colors.indigo.shade200),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          const Icon(Icons.waving_hand_rounded, size: 36, color: Colors.indigo),
          const SizedBox(width: 12),
          Expanded(
            child: AnimatedTextKit(
              animatedTexts: [
                TypewriterAnimatedText(
                  'Good Morning, Teacher!',
                  textStyle: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.indigo,
                  ),
                  speed: const Duration(milliseconds: 80),
                ),
              ],
              totalRepeatCount: 1,
            ),
          ),
        ],
      ),
    );
  }

  Widget buildAnnouncementsCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.orange.shade50,
        border: Border.all(color: Colors.orange.shade200),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          const Icon(Icons.campaign, color: Colors.orange, size: 28),
          const SizedBox(width: 14),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Latest Announcement",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                SizedBox(height: 4),
                Text(
                    "All teachers are required to submit mid-term reports by 10th Aug.",
                    style: TextStyle(fontSize: 12, color: Colors.black87)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildUpcomingClassesCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.lightBlue.shade50,
        border: Border.all(color: Colors.lightBlue.shade200),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          const Icon(Icons.schedule, color: Colors.lightBlue, size: 28),
          const SizedBox(width: 14),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Upcoming Classes",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                SizedBox(height: 4),
                Text(
                    "Math - 10:00 AM\nScience - 12:30 PM\nEnglish - 2:00 PM",
                    style: TextStyle(fontSize: 12, color: Colors.black87)),
              ],
            ),
          ),
        ],
      ),
    );
  }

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
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.indigo.withOpacity(0.08),
              blurRadius: 6,
              offset: const Offset(2, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 30, color: Colors.indigo),
            const SizedBox(height: 10),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }
}
