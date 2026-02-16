import 'package:cloud_functions/cloud_functions.dart';

class PayoutService {
  final _fn = FirebaseFunctions.instance;

  /// Create Razorpay linked seller account
  Future<String> createSellerAccount({
    required String name,
    required String email,
    required String phone,
  }) async {
    final res = await _fn.httpsCallable("createSellerAccount").call({
      "name": name,
      "email": email,
      "phone": phone,
    });

    return res.data["accountId"];
  }

  /// Create split payment order
  Future<Map> createSplitOrder({
    required String orderId,
    required int amountPaise,
    required String sellerAccountId,
  }) async {
    final res = await _fn.httpsCallable("createSplitOrder").call({
      "orderId": orderId,
      "amount": amountPaise,
      "sellerAccountId": sellerAccountId,
    });

    return Map<String, dynamic>.from(res.data);
  }
}
