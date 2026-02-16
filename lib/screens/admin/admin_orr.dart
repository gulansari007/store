import 'package:flutter/material.dart';
import 'package:flutter_application_1/controllers/admin/admin_controller.dart';
import 'package:get/get.dart';

class AdminOrdersScreen extends StatelessWidget {
  final c = Get.put(AdminController());

  AdminOrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Orders")),

      body: StreamBuilder(
        stream: c.orders(),
        builder: (_, snap) {
          if (!snap.hasData) return SizedBox();

          double revenue = 0;
          for (var o in snap.data!.docs) {
            if (o["paymentStatus"] == "paid") {
              revenue += o["total"];
            }
          }

          return Column(
            children: [
              Padding(
                padding: EdgeInsets.all(12),
                child: Text(
                  "Total Revenue ₹$revenue",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),

              Expanded(
                child: ListView(
                  children: snap.data!.docs.map((o) {
                    return ListTile(
                      title: Text(o["id"].substring(0, 6)),
                      subtitle: Text(o["orderStatus"]),
                    );
                  }).toList(),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
