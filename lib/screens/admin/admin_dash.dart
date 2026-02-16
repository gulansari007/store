import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/admin/admin_orr.dart';
import 'package:flutter_application_1/screens/admin/admin_pro.dart';
import 'package:flutter_application_1/screens/admin/admin_us.dart';
import 'package:get/get.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Admin Panel")),

      body: ListView(
        children: [
          ListTile(
            title: Text("Users"),
            onTap: () => Get.to(() => AdminUsersScreen()),
          ),

          ListTile(
            title: Text("Products"),
            onTap: () => Get.to(() => AdminProductsScreen()),
          ),

          ListTile(
            title: Text("Orders"),
            onTap: () => Get.to(() => AdminOrdersScreen()),
          ),
        ],
      ),
    );
  }
}
