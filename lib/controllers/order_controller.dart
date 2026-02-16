import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_application_1/controllers/cart_controller.dart';
import 'package:flutter_application_1/services/payment_service.dart';
import 'package:flutter_application_1/services/payout_service.dart';
import 'package:get/get.dart';
import 'package:uuid/uuid.dart';

class OrderController extends GetxController {
  final db = FirebaseFirestore.instance;
  final userId = FirebaseAuth.instance.currentUser!.uid;

  final cart = Get.find<CartController>();

  var loading = false.obs;

  //

  final payout = PayoutService();
  final payment = PaymentService();

  Future startCheckout({
    required String orderId,
    required double total,
    required String sellerAccountId,
  }) async {
    /// 1️⃣ call Cloud Function (index.js)
    final splitOrder = await payout.createSplitOrder(
      orderId: orderId,
      amountPaise: (total * 100).toInt(),
      sellerAccountId: sellerAccountId,
    );

    final razorOrderId = splitOrder["id"];

    /// 2️⃣ init razorpay listeners
    payment.init(
      onSuccess: (pid) {
        Get.snackbar("Success", "Payment successful");
      },
      onError: (msg) {
        Get.snackbar("Error", msg);
      },
    );

    /// 3️⃣ open razorpay UI
    payment.open(orderId: razorOrderId, amountPaise: (total * 100).toInt());
  }

  @override
  void onClose() {
    payment.dispose();
    super.onClose();
  }

  Future placeOrder({
    required String address,
    required String paymentMethod,
  }) async {
    try {
      loading(true);

      final cartSnap = await cart.cartRef.get();

      if (cartSnap.docs.isEmpty) {
        Get.snackbar("Cart", "Cart empty");
        return;
      }

      List items = [];
      double total = 0;

      for (var d in cartSnap.docs) {
        final x = d.data() as Map<String, dynamic>;
        items.add(x);
        total += x["price"] * x["qty"];
      }

      final orderId = const Uuid().v4();

      await db.collection("orders").doc(orderId).set({
        "id": orderId,
        "userId": userId,
        "items": items,
        "total": total,
        "address": address,
        "paymentMethod": paymentMethod,
        "paymentStatus": "pending",
        "orderStatus": "placed",
        "createdAt": FieldValue.serverTimestamp(),
      });

      await cart.clearCart();

      Get.snackbar("Success", "Order placed");

      Get.back(); // go back from checkout
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      loading(false);
    }
  }

  Stream<QuerySnapshot<Map<String, dynamic>>> myOrders() {
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      /// emit fake empty snapshot trigger using orders limit 0
      return FirebaseFirestore.instance
          .collection("orders")
          .limit(0)
          .snapshots();
    }

    return FirebaseFirestore.instance
        .collection("orders")
        .where("userId", isEqualTo: user.uid)
        .snapshots();
  }

  //
  Future payOnline({required double total, required String address}) async {
    payment.init(
      onSuccess: (paymentId) async {
        await placeOrderAfterPayment(
          address: address,
          paymentMethod: "Online",
          paymentId: paymentId,
        );
      },
      onError: (msg) {
        Get.snackbar("Payment Failed", msg);
      },
    );
  }

  //
  Future placeOrderAfterPayment({
    required String address,
    required String paymentMethod,
    required String paymentId,
  }) async {
    final cartSnap = await cart.cartRef.get();

    List items = [];
    double total = 0;

    for (var d in cartSnap.docs) {
      final x = d.data() as Map<String, dynamic>;
      items.add(x);
      total += x["price"] * x["qty"];
    }

    final orderId = const Uuid().v4();

    await db.collection("orders").doc(orderId).set({
      "id": orderId,
      "userId": userId,
      "items": items,
      "total": total,
      "address": address,
      "paymentMethod": paymentMethod,
      "paymentStatus": "paid",
      "paymentId": paymentId,
      "orderStatus": "placed",
      "createdAt": FieldValue.serverTimestamp(),
    });

    await cart.clearCart();

    Get.snackbar("Success", "Payment successful & order placed");
  }
}
