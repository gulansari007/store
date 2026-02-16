import 'package:cloud_firestore/cloud_firestore.dart';

class ProductModel {
  String id;
  String sellerId;
  String title;
  String description;
  double price;
  List<String> images;
  String category;
  int stock;
  DateTime createdAt;

  ProductModel({
    required this.id,
    required this.sellerId,
    required this.title,
    required this.description,
    required this.price,
    required this.images,
    required this.category,
    required this.stock,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      "id": id,
      "sellerId": sellerId,
      "title": title,
      "description": description,
      "price": price,
      "images": images,
      "category": category,
      "stock": stock,
      "createdAt": createdAt,
    };
  }

  factory ProductModel.fromMap(String id, Map<String, dynamic> data) {
    return ProductModel(
      id: id,
      sellerId: data["sellerId"] ?? "",
      title: data["title"] ?? "",
      description: data["description"] ?? "",
      price: (data["price"] ?? 0).toDouble(),
      images: List<String>.from(data["images"] ?? []),
      category: data["category"] ?? "",
      stock: data["stock"] ?? 0,
      createdAt: data["createdAt"] is Timestamp
          ? (data["createdAt"] as Timestamp).toDate()
          : data["createdAt"] as DateTime,
    );
  }
}
