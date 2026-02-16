import 'package:flutter/material.dart';
import 'package:flutter_application_1/controllers/seller/seller_controller.dart';
import 'package:get/get.dart';

class SellerProductsScreen extends StatelessWidget {
  final c = Get.put(SellerController());

  SellerProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("My Products")),

      body: StreamBuilder(
        stream: c.myProducts(),
        builder: (_, snap) {
          if (!snap.hasData) {
            return Center(child: CircularProgressIndicator());
          }

          final docs = snap.data!.docs;

          if (docs.isEmpty) {
            return Center(child: Text("No products"));
          }

          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (_, i) {
              final p = docs[i];

              return Card(
                child: ListTile(
                  leading: Image.network(p["images"][0]),
                  title: Text(p["title"]),
                  subtitle: Text("₹ ${p["price"]}"),

                  trailing: IconButton(
                    icon: Icon(Icons.delete),
                    onPressed: () => c.deleteProduct(p.id),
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
