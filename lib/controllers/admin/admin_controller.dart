import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get/get.dart';

class AdminController extends GetxController {
  final db = FirebaseFirestore.instance;

  Stream<QuerySnapshot> users() => db.collection("users").snapshots();

  Stream<QuerySnapshot> products() => db.collection("products").snapshots();

  Stream<QuerySnapshot> orders() => db.collection("orders").snapshots();

  Future deleteProduct(String id) async {
    await db.collection("products").doc(id).delete();
    Get.snackbar("Removed", "Product deleted");
  }

  Future blockUser(String uid) async {
    await db.collection("users").doc(uid).update({"blocked": true});
  }

  Future changeUserRole(String uid, String role) async {
    await db.collection("users").doc(uid).update({"role": role});
  }

  Future updateOrderStatus(String id, String status) async {
    await db.collection("orders").doc(id).update({"orderStatus": status});
  }
}
