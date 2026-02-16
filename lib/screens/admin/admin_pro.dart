import 'package:flutter/material.dart';
import 'package:flutter_application_1/controllers/admin/admin_controller.dart';
import 'package:get/get.dart';

class AdminProductsScreen extends StatelessWidget {
  final c = Get.put(AdminController());

  AdminProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("All Products")),

      body: StreamBuilder(
        stream: c.products(),
        builder: (_, snap) {
          if (!snap.hasData) return SizedBox();

          return ListView(
            children: snap.data!.docs.map((p) {
              return ListTile(
                leading: Image.network(p["images"][0]),
                title: Text(p["title"]),
                subtitle: Text("₹ ${p["price"]}"),
                trailing: IconButton(
                  icon: Icon(Icons.delete),
                  onPressed: () => c.deleteProduct(p.id),
                ),
              );
            }).toList(),
          );
        },
      ),
    );
  }
}
