import 'package:flutter/material.dart';
import 'package:school_app/screen/parent/components/child_selector_dropdown.dart';

class ParentHomeScreen extends StatefulWidget {
  const ParentHomeScreen({super.key});

  @override
  State<ParentHomeScreen> createState() => _ParentHomeScreenState();
}

class _ParentHomeScreenState extends State<ParentHomeScreen> {
  String selectedChild = 'Aryan Juneja';
  final List<String> children = ['Aryan Juneja', 'Kavya Juneja'];

  final tiles = [
    {
      'title': 'Add Your Child',
      'icon': Icons.person_add,
      'onTap': () {},
    },
    {
      'title': 'Track Attendance',
      'icon': Icons.fact_check_outlined,
      'onTap': () {},
    },
    {
      'title': 'Pay Fees',
      'icon': Icons.attach_money,
      'onTap': () {},
    },
    {
      'title': 'Rate Your Child',
      'icon': Icons.star_rate,
      'onTap': () {},
    },
    {
      'title': 'Raise Complaint',
      'icon': Icons.report_problem,
      'onTap': () {},
    },
    {
      'title': 'View Calendar',
      'icon': Icons.calendar_today,
      'onTap': () {},
    },
    {
      'title': 'Assignments',
      'icon': Icons.assignment,
      'onTap': () {},
    },
    {
      'title': 'Progress Report',
      'icon': Icons.insights,
      'onTap': () {},
    },
    {
      'title': 'Report Card',
      'icon': Icons.file_download,
      'onTap': () {},
    },
    {
      'title': 'Chat with Teacher',
      'icon': Icons.chat,
      'onTap': () {},
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(20, 40, 20, 24),
                decoration: const BoxDecoration(
                  color: Colors.teal,
                  borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Welcome, Parent!',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 12),
                    ChildDropdownSelector(
                      selectedChild: selectedChild,
                      children: children,
                      onChanged: (val) => setState(() => selectedChild = val!),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // News & Reminders
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    buildInfoCard(
                      title: '📢 Latest News',
                      icon: Icons.newspaper,
                      color: Colors.deepPurple,
                      message: 'PTM is scheduled on 8th Aug. Holiday on 15th Aug (Independence Day)',
                    ),
                    const SizedBox(height: 12),
                    buildInfoCard(
                      title: '📝 Upcoming Exams',
                      icon: Icons.access_alarm,
                      color: Colors.orange,
                      message: 'Maths: 9th Aug\nScience: 12th Aug',
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Grid Section
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Wrap(
                  runSpacing: 16,
                  spacing: 16,
                  children: tiles.map((tile) {
                    return SizedBox(
                      width: MediaQuery.of(context).size.width / 3 - 24,
                      child: buildTile(
                        title: tile['title'] as String,
                        icon: tile['icon'] as IconData,
                        onTap: tile['onTap'] as VoidCallback,
                      ),
                    );
                  }).toList(),
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  // Grid Tile Widget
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
              color: Colors.teal.withOpacity(0.08),
              blurRadius: 8,
              offset: const Offset(2, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 30, color: Colors.teal),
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

  // Info Card Widget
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
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: color,
                    )),
                const SizedBox(height: 4),
                Text(message,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Colors.black87,
                      height: 1.4,
                    )),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
