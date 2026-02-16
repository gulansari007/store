import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_application_1/modals/product_modal.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  final db = FirebaseFirestore.instance;

  var category = "All".obs;

  // Stream<List<ProductModel>> productsStream() {
  //   Query query = db
  //       .collection("products")
  //       .orderBy("createdAt", descending: true);

  //   if (category.value != "All") {
  //     query = query.where("category", isEqualTo: category.value);
  //   }

  //   return query.snapshots().map(
  //     (snap) => snap.docs
  //         .map((d) => ProductModel.fromMap(d.data() as Map<String, dynamic>))
  //         .toList(),
  //   );
  // }
  //
  /// manual refresh trigger
  var refreshTick = 0.obs;

  Stream<List<ProductModel>> productsStream() {
    refreshTick.value;
    Query query = FirebaseFirestore.instance.collection("products");

    if (category.value != "All") {
      query = query.where("category", isEqualTo: category.value);
    }

    return query.snapshots().map((snap) {
      return snap.docs.map((doc) {
        return ProductModel.fromMap(doc.id, doc.data() as Map<String, dynamic>);
      }).toList();
    });
  }

  /// pull to refresh
  @override
  Future refresh() async {
    refreshTick.value++;
  }

  //

  void refreshh() {
    category.refresh();
  }

  //

  var offline = false.obs;

  @override
  void onInit() {
    super.onInit();

    Connectivity().onConnectivityChanged.listen((r) {
      offline.value = r == ConnectivityResult.none;
    });
  }

  //

  Stream<List<ProductModel>> dealsStream() {
    return FirebaseFirestore.instance
        .collection("products")
        .where("isDeal", isEqualTo: true)
        .limit(10)
        .snapshots()
        .map(
          (snap) => snap.docs
              .map((d) => ProductModel.fromMap(d.id, d.data()))
              .toList(),
        );
  }
}
