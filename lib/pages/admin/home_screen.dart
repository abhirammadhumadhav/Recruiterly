import 'package:cades_flutter_template/controller/user/user_signin_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/get_instance.dart';

class AdminHomeScreen extends StatelessWidget {
   AdminHomeScreen({super.key});
 
 final UserSigninController userSigninController = Get.put(UserSigninController());

  @override
  Widget build(BuildContext context) {
    final screenwidth = MediaQuery.of(context).size.width;
    final crossAxisCount = screenwidth < 600 ? 2 : 3;
    final padding = screenwidth * 0.04;
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
            onPressed: () {
             userSigninController.logout();
            },
          ),
        ],
        title: const Text('Admin Dashboard'),
      ),
      body: Padding(
        padding: EdgeInsets.all(padding),
        child: GridView.count(
          crossAxisCount: crossAxisCount,
          crossAxisSpacing: padding / 2,
          mainAxisSpacing: padding / 2,
          children: [
            _buildDashboardTile(context, "Job Roles", Icons.work, '/jobRoles'),
            _buildDashboardTile(context, "Skills", Icons.star, '/skills'),
            _buildDashboardTile(
                context, "Experience Levels", Icons.timeline, '/experience'),
            _buildDashboardTile(
                context, "Locations", Icons.location_on, '/locations'),
            _buildDashboardTile(
                context, "Salary Ranges", Icons.attach_money, '/salary'),
          ],
        ),
      ),
    );
  }

  Widget _buildDashboardTile(
      BuildContext context, String title, IconData icon, String route) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, route),
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 40),
              const SizedBox(height: 8),
              Text(title, style: const TextStyle(fontSize: 16)),
            ],
          ),
        ),
      ),
    );
  }
}
