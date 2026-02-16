import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/controllers/order_controller.dart';
import 'package:get/get.dart';

class OrderHistoryScreen extends StatelessWidget {
  final c = Get.put(OrderController());

  OrderHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("My Orders")),

      body: Builder(
        builder: (_) {
          final user = FirebaseAuth.instance.currentUser;

          /// 👤 guest mode — no stream at all
          if (user == null) {
            return Center(child: Text("Login to see your orders"));
          }

          return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
            stream: c.myOrders(),
            builder: (_, snap) {
              if (snap.connectionState == ConnectionState.waiting) {
                return Center(child: CircularProgressIndicator());
              }

              if (snap.hasError) {
                return Center(child: Text("Error loading orders"));
              }

              final docs = snap.data?.docs ?? [];

              if (docs.isEmpty) {
                return Center(child: Text("No orders"));
              }

              return ListView.builder(
                itemCount: docs.length,
                itemBuilder: (_, i) {
                  final o = docs[i].data();

                  return Card(
                    child: ListTile(
                      title: Text(
                        "Order #${(o["id"] ?? "").toString().substring(0, 6)}",
                      ),
                      subtitle: Text(
                        "₹ ${o["total"] ?? 0} • ${o["orderStatus"] ?? "pending"}",
                      ),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
