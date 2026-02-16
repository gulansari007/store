import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

class AuthController extends GetxController {
  final auth = FirebaseAuth.instance;
  final db = FirebaseFirestore.instance;

  var loading = false.obs;

  Future signup({
    required String email,
    required String pass,
    required String name,
    required String role,
  }) async {
    try {
      loading(true);

      final cred = await auth.createUserWithEmailAndPassword(
        email: email,
        password: pass,
      );

      await db.collection("users").doc(cred.user!.uid).set({
        "id": cred.user!.uid,
        "name": name,
        "email": email,
        "role": role,
        "createdAt": FieldValue.serverTimestamp(),
      });

      Get.snackbar("Success", "Account created");
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      loading(false);
    }
  }

  Future login(String email, String pass) async {
    await auth.signInWithEmailAndPassword(email: email, password: pass);
  }

  Future logout() async => auth.signOut();
}
