import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_application_1/screens/authentication/login_screen.dart';
import 'package:get/get.dart';

bool requireLogin() {
  if (FirebaseAuth.instance.currentUser == null) {
    Get.to(() => LoginScreen());
    Get.snackbar("Login Required", "Please login to continue");
    return false;
  }
  return true;
}
