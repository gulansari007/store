import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/seller/seller_or.dart';
import 'package:flutter_application_1/screens/seller/seller_pro.dart';
import 'package:flutter_application_1/screens/views/upoad_screen.dart';
import 'package:get/get.dart';

class SellerDashboardScreen extends StatelessWidget {
  const SellerDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Seller Dashboard")),

      body: ListView(
        children: [
          ListTile(
            title: Text("My Products"),
            leading: Icon(Icons.inventory),
            onTap: () => Get.to(() => SellerProductsScreen()),
          ),

          ListTile(
            title: Text("My Orders"),
            leading: Icon(Icons.shopping_bag),
            onTap: () => Get.to(() => SellerOrdersScreen()),
          ),

          ListTile(
            title: Text("Upload New Product"),
            leading: Icon(Icons.add_box),
            onTap: () => Get.to(() => SellerUploadScreen()),
          ),
        ],
      ),
    );
  }
}
