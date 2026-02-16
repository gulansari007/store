import 'package:flutter/material.dart';
import 'package:flutter_application_1/controllers/admin/admin_controller.dart';
import 'package:get/get.dart';

class AdminUsersScreen extends StatelessWidget {
  final c = Get.put(AdminController());

  AdminUsersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Users")),

      body: StreamBuilder(
        stream: c.users(),
        builder: (_, snap) {
          if (!snap.hasData) return SizedBox();

          return ListView(
            children: snap.data!.docs.map((u) {
              return ListTile(
                title: Text(u["email"]),
                subtitle: Text(u["role"]),

                trailing: DropdownButton<String>(
                  value: u["role"],
                  items: ["customer", "seller", "admin"]
                      .map((r) => DropdownMenuItem(value: r, child: Text(r)))
                      .toList(),
                  onChanged: (v) => c.changeUserRole(u.id, v!),
                ),
              );
            }).toList(),
          );
        },
      ),
    );
  }
}
