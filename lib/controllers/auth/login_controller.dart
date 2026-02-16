import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';

class LoginController extends GetxController {
  final _auth = FirebaseAuth.instance;

  var loading = false.obs;

  Future login({required String email, required String password}) async {
    try {
      loading(true);

      await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );

      Get.snackbar("Success", "Welcome back 👋");

      /// No navigation here — AuthGate will auto switch screen
    } on FirebaseAuthException catch (e) {
      Get.snackbar("Login Failed", e.message ?? "Auth error");
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      loading(false);
    }
  }
  //

  Future forgotPassword(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email.trim());
      Get.snackbar("Reset Email Sent", "Check your inbox to reset password");
    } on FirebaseAuthException catch (e) {
      Get.snackbar("Error", e.message ?? "Failed");
    }
  }
  //

  final GoogleSignIn _google = GoogleSignIn.instance;

  Future loginWithGoogle() async {
    try {
      loading(true);

      /// init new API
      await _google.initialize();

      /// open google account picker
      final account = await _google.authenticate();

      /// ✅ NEW — get ID token only
      final idToken = account.id;

      final cred = GoogleAuthProvider.credential(idToken: idToken);

      final userCred = await _auth.signInWithCredential(cred);

      final uid = userCred.user!.uid;

      /// ensure firestore user exists
      final doc = await FirebaseFirestore.instance
          .collection("users")
          .doc(uid)
          .get();

      if (!doc.exists) {
        await FirebaseFirestore.instance.collection("users").doc(uid).set({
          "email": userCred.user!.email,
          "name": userCred.user!.displayName,
          "role": "customer",
          "createdAt": FieldValue.serverTimestamp(),
        });
      }
    } catch (e) {
      Get.snackbar("Google Login Failed", e.toString());
    } finally {
      loading(false);
    }
  }
}
