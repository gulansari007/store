import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

class SellerController extends GetxController {
  final db = FirebaseFirestore.instance;
  final sellerId = FirebaseAuth.instance.currentUser!.uid;

  /// Seller products
  Stream<QuerySnapshot> myProducts() {
    return db
        .collection("products")
        .where("sellerId", isEqualTo: sellerId)
        .orderBy("createdAt", descending: true)
        .snapshots();
  }

  Future deleteProduct(String id) async {
    await db.collection("products").doc(id).delete();
    Get.snackbar("Deleted", "Product removed");
  }

  /// All orders stream
  Stream<QuerySnapshot> allOrders() {
    return db
        .collection("orders")
        .orderBy("createdAt", descending: true)
        .snapshots();
  }

  /// Update order status
  Future updateOrderStatus(String orderId, String status) async {
    await db.collection("orders").doc(orderId).update({"orderStatus": status});

    Get.snackbar("Updated", status);
  }
}
