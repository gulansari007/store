import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

class PhoneAuthController extends GetxController {
  final auth = FirebaseAuth.instance;
  final db = FirebaseFirestore.instance;

  var loading = false.obs;
  var secondsLeft = 0.obs;
  var canResend = true.obs;

  String? verificationId;

  /* ---------------- RATE LIMIT CHECK ---------------- */

  Future<bool> _canSendOtp(String phone) async {
    final doc = await db.collection("otp_limits").doc(phone).get();

    final today = DateTime.now().toIso8601String().substring(0, 10);

    if (!doc.exists) {
      await db.collection("otp_limits").doc(phone).set({
        "count": 1,
        "date": today,
      });
      return true;
    }

    final data = doc.data()!;
    if (data["date"] != today) {
      await doc.reference.set({"count": 1, "date": today});
      return true;
    }

    if (data["count"] >= 3) {
      Get.snackbar("Limit Reached", "Max 3 OTP per day allowed");
      return false;
    }

    await doc.reference.update({"count": FieldValue.increment(1)});

    return true;
  }

  /* ---------------- TIMER ---------------- */

  void _startTimer() {
    secondsLeft.value = 60;
    canResend.value = false;

    ever(secondsLeft, (_) {
      if (secondsLeft.value <= 0) {
        canResend.value = true;
      }
    });

    Future.doWhile(() async {
      await Future.delayed(Duration(seconds: 1));
      secondsLeft.value--;
      return secondsLeft.value > 0;
    });
  }

  /* ---------------- SEND OTP ---------------- */

  Future sendOtp(String phone) async {
    if (!await _canSendOtp(phone)) return;

    loading(true);

    await auth.verifyPhoneNumber(
      phoneNumber: phone,

      /// ✅ AUTO OTP FILL SUPPORT
      verificationCompleted: (cred) async {
        await auth.signInWithCredential(cred);
        await _ensureUserDoc(auth.currentUser!);
      },

      verificationFailed: (e) {
        Get.snackbar("OTP Failed", e.message ?? "");
        loading(false);
      },

      codeSent: (verId, _) {
        verificationId = verId;
        _startTimer();
        Get.toNamed("/otp");
        loading(false);
      },

      codeAutoRetrievalTimeout: (verId) {
        verificationId = verId;
        loading(false);
      },
    );
  }

  /* ---------------- VERIFY OTP ---------------- */

  Future verifyOtp(String code) async {
    try {
      loading(true);

      final cred = PhoneAuthProvider.credential(
        verificationId: verificationId!,
        smsCode: code,
      );

      final userCred = await auth.signInWithCredential(cred);

      await _ensureUserDoc(userCred.user!);
    } catch (e) {
      Get.snackbar("Invalid OTP", "Try again");
    } finally {
      loading(false);
    }
  }

  /* ---------------- FIRESTORE USER ---------------- */

  Future _ensureUserDoc(User user) async {
    final doc = await db.collection("users").doc(user.uid).get();

    if (!doc.exists) {
      await db.collection("users").doc(user.uid).set({
        "phone": user.phoneNumber,
        "role": "customer",
        "createdAt": FieldValue.serverTimestamp(),
      });
    }
  }
}
