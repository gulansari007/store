import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:uuid/uuid.dart';

class ProductController extends GetxController {
  final picker = ImagePicker();
  var images = <File>[].obs;
  var loading = false.obs;

  final db = FirebaseFirestore.instance;
  final storage = FirebaseStorage.instance;

  Future pickImages() async {
    final picked = await picker.pickMultiImage();
    images.value = picked.map((e) => File(e.path)).toList();
  }

  Future<List<String>> uploadImages(String productId) async {
    List<String> urls = [];

    for (var file in images) {
      final ref = storage.ref().child(
        "products/$productId/${DateTime.now().millisecondsSinceEpoch}.jpg",
      );

      await ref.putFile(file);
      final url = await ref.getDownloadURL();
      urls.add(url);
    }

    return urls;
  }

  Future uploadProduct({
    required String title,
    required String desc,
    required double price,
    required String category,
    required int stock,
  }) async {
    try {
      loading(true);

      final sellerId = FirebaseAuth.instance.currentUser!.uid;
      final productId = const Uuid().v4();

      final imageUrls = await uploadImages(productId);

      await db.collection("products").doc(productId).set({
        "id": productId,
        "sellerId": sellerId,
        "title": title,
        "description": desc,
        "price": price,
        "category": category,
        "stock": stock,
        "images": imageUrls,
        "createdAt": FieldValue.serverTimestamp(),
      });

      images.clear();

      Get.snackbar("Success", "Product uploaded");
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      loading(false);
    }
  }
}
