import 'package:flutter/material.dart';
import 'package:flutter_application_1/controllers/seller/seller_controller.dart';
import 'package:get/get.dart';

class SellerOrdersScreen extends StatelessWidget {
  final c = Get.put(SellerController());

  SellerOrdersScreen({super.key});

  bool containsMyItem(List items, String sellerId) {
    return items.any((i) => i["sellerId"] == sellerId);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Orders")),

      body: StreamBuilder(
        stream: c.allOrders(),
        builder: (_, snap) {
          if (!snap.hasData) {
            return Center(child: CircularProgressIndicator());
          }

          final docs = snap.data!.docs
              .where((d) => containsMyItem(d["items"], c.sellerId))
              .toList();

          if (docs.isEmpty) {
            return Center(child: Text("No orders"));
          }

          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (_, i) {
              final o = docs[i];

              return Card(
                child: ListTile(
                  title: Text("Order ${o["id"].substring(0, 6)}"),
                  subtitle: Text(o["orderStatus"]),

                  trailing: DropdownButton<String>(
                    value: o["orderStatus"],
                    items: ["placed", "packed", "shipped", "delivered"]
                        .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                        .toList(),
                    onChanged: (v) => c.updateOrderStatus(o.id, v!),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
