import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

import '../../../services/payout_service.dart';

class SellerKycController extends GetxController {
  final name = "".obs;
  final email = "".obs;
  final phone = "".obs;

  var loading = false.obs;

  final payout = PayoutService();
  final db = FirebaseFirestore.instance;

  Future submitKyc() async {
    try {
      loading(true);

      final uid = FirebaseAuth.instance.currentUser!.uid;

      /// 1️⃣ Save seller basic profile
      await db.collection("sellers").doc(uid).set({
        "legalName": name.value,
        "email": email.value,
        "phone": phone.value,
        "kycStatus": "pending",
        "createdAt": FieldValue.serverTimestamp(),
      });

      /// 2️⃣ Create Razorpay linked account (calls index.js)
      final accId = await payout.createSellerAccount(
        name: name.value,
        email: email.value,
        phone: phone.value,
      );

      /// 3️⃣ Save linked account id
      await db.collection("sellers").doc(uid).update({
        "razorpayAccountId": accId,
        "kycStatus": "created",
      });

      Get.snackbar("Success", "Seller payout account created");
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      loading(false);
    }
  }
}
