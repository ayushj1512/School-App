import 'package:flutter/material.dart';
import 'package:school_app/screen/admin/admin_home_screen.dart';
import 'package:school_app/screen/admission/admission_home_screen.dart';
import 'package:school_app/screen/fee/fee_payment_screen.dart';
import 'package:school_app/screen/parent/parent_home_screen.dart';
import 'package:school_app/screen/student/student_home_screen.dart';
import 'package:school_app/screen/superadmin/superadmin_home_screen.dart';
import 'package:school_app/screen/teacher/teacher_home_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void navigateTo(BuildContext context, Widget screen) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
  }

  @override
  Widget build(BuildContext context) {
    final roles = [
      {
        'label': 'Parent',
        'icon': Icons.family_restroom,
        'color': Colors.teal,
        'screen': const ParentHomeScreen()
      },
      {
        'label': 'Student',
        'icon': Icons.school,
        'color': Colors.blue,
        'screen': const StudentHomeScreen()
      },
      {
        'label': 'Teacher',
        'icon': Icons.person_outline,
        'color': Colors.indigo,
        'screen': TeacherHomeScreen()
      },
      {
        'label': 'Admin',
        'icon': Icons.admin_panel_settings,
        'color': Colors.orange,
        'screen': const AdminHomeScreen()
      },
      {
        'label': 'Super Admin',
        'icon': Icons.security,
        'color': Colors.purple,
        'screen': const SuperAdminHomeScreen()
      },
      {
        'label': 'Pay Fee',
        'icon': Icons.payment,
        'color': Colors.green,
        'screen': const PayFeeScreen()
      },
    ];

    return Scaffold(
      backgroundColor: Colors.deepPurple,
      body: SafeArea(
        child: Column(
          children: [
            buildHeader(),
            buildAdmissionCard(context),
            const SizedBox(height: 10),
            Expanded(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
                ),
                child: Center(
                  child: Wrap(
                    spacing: 20,
                    runSpacing: 20,
                    alignment: WrapAlignment.center,
                    children: roles.map((role) {
                      return GestureDetector(
                        onTap: () => navigateTo(context, role['screen'] as Widget),
                        child: Container(
                          width: MediaQuery.of(context).size.width / 2.5,
                          height: 130,
                          decoration: BoxDecoration(
                            color: (role['color'] as Color).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: role['color'] as Color, width: 1.5),
                            boxShadow: [
                              BoxShadow(
                                color: (role['color'] as Color).withOpacity(0.3),
                                blurRadius: 10,
                                offset: const Offset(2, 4),
                              ),
                            ],
                          ),
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(role['icon'] as IconData, size: 40, color: role['color'] as Color),
                              const SizedBox(height: 12),
                              Text(
                                role['label'] as String,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                  color: role['color'] as Color,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildHeader() {
    return Container(
      color: Colors.deepPurple,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 30,
            backgroundColor: Colors.white,
            child: Icon(Icons.school, color: Colors.deepPurple, size: 30),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  "Modern Scholars International",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  "Empowering Education Digitally",
                  style: TextStyle(
                    fontSize: 14,
                    fontStyle: FontStyle.italic,
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget buildAdmissionCard(BuildContext context) {
    return GestureDetector(
      onTap: () => navigateTo(context, const AdmissionScreen()),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.amber.shade100,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.amber.shade700, width: 2),
            boxShadow: [
              BoxShadow(
                color: Colors.amber.shade200.withOpacity(0.5),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: const [
              Icon(Icons.how_to_reg, size: 40, color: Colors.deepOrange),
              SizedBox(width: 16),
              Expanded(
                child: Text(
                  "New Admission\nApply Now",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepOrange,
                  ),
                ),
              ),
              Icon(Icons.arrow_forward_ios, color: Colors.deepOrange),
            ],
          ),
        ),
      ),
    );
  }
}
