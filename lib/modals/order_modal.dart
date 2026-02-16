class OrderModel {
  String id;
  String userId;
  List items;
  double total;
  String address;
  String paymentMethod;
  String paymentStatus;
  String orderStatus;
  DateTime createdAt;

  OrderModel({
    required this.id,
    required this.userId,
    required this.items,
    required this.total,
    required this.address,
    required this.paymentMethod,
    required this.paymentStatus,
    required this.orderStatus,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() => {
    "id": id,
    "userId": userId,
    "items": items,
    "total": total,
    "address": address,
    "paymentMethod": paymentMethod,
    "paymentStatus": paymentStatus,
    "orderStatus": orderStatus,
    "createdAt": createdAt,
  };
}
