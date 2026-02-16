import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

class MainNavController extends GetxController {
  var index = 0.obs;

  /// guest / customer / seller / admin
  var role = "guest".obs;

  /// badge counts
  var cartCount = 0.obs;
  var orderCount = 0.obs;

  void change(int i) => index.value = i;

  @override
  void onInit() {
    super.onInit();

    /// ✅ listen auth state instead of using currentUser!
    FirebaseAuth.instance.authStateChanges().listen(_onAuthChanged);
  }

  /* ---------------- AUTH STATE ---------------- */

  void _onAuthChanged(User? user) {
    if (user == null) {
      /// guest mode reset
      role.value = "guest";
      cartCount.value = 0;
      orderCount.value = 0;
      index.value = 0;
      return;
    }

    _loadRole(user.uid);
    _listenBadges(user.uid);
  }

  /* ---------------- ROLE ---------------- */

  Future _loadRole(String uid) async {
    final doc = await FirebaseFirestore.instance
        .collection("users")
        .doc(uid)
        .get();

    role.value = doc.data()?["role"] ?? "customer";
  }

  /* ---------------- BADGES ---------------- */

  void _listenBadges(String uid) {
    FirebaseFirestore.instance
        .collection("carts")
        .doc(uid)
        .collection("items")
        .snapshots()
        .listen((s) {
          cartCount.value = s.docs.length;
        });

    FirebaseFirestore.instance
        .collection("orders")
        .where("userId", isEqualTo: uid)
        .snapshots()
        .listen((s) {
          orderCount.value = s.docs.length;
        });
  }
}
