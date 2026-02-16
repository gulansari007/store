import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

class CartController extends GetxController {
  final db = FirebaseFirestore.instance;
  final userId = FirebaseAuth.instance.currentUser!.uid;

  CollectionReference get cartRef =>
      db.collection("carts").doc(userId).collection("items");

  /// Add to cart
  Future addToCart({
    required String productId,
    required String title,
    required double price,
    required String image,
    required String sellerId,
  }) async {
    final doc = await cartRef.doc(productId).get();

    if (doc.exists) {
      await cartRef.doc(productId).update({"qty": FieldValue.increment(1)});
    } else {
      await cartRef.doc(productId).set({
        "productId": productId,
        "title": title,
        "price": price,
        "image": image,
        "sellerId": sellerId,
        "qty": 1,
        "addedAt": FieldValue.serverTimestamp(),
      });
    }
  }

  /// Change quantity
  Future changeQty(String id, int qty) async {
    if (qty <= 0) {
      await cartRef.doc(id).delete();
    } else {
      await cartRef.doc(id).update({"qty": qty});
    }
  }

  /// Stream cart
  Stream<QuerySnapshot> cartStream() {
    return cartRef.snapshots();
  }

  /// Clear cart
  Future clearCart() async {
    final snap = await cartRef.get();
    for (var d in snap.docs) {
      await d.reference.delete();
    }
  }
  //

  /// Delete single item
  Future deleteItem(String productId) async {
    try {
      await cartRef.doc(productId).delete();

      Get.snackbar("Cart", "Item removed", snackPosition: SnackPosition.BOTTOM);
    } catch (e) {
      Get.snackbar(
        "Error",
        "Failed to remove item",
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }
}
