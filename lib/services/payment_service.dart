import 'package:razorpay_flutter/razorpay_flutter.dart';

class PaymentService {
  late Razorpay razor;

  void init({
    required Function(String paymentId) onSuccess,
    required Function(String msg) onError,
  }) {
    razor = Razorpay();

    razor.on(Razorpay.EVENT_PAYMENT_SUCCESS, (PaymentSuccessResponse r) {
      onSuccess(r.paymentId!);
    });

    razor.on(Razorpay.EVENT_PAYMENT_ERROR, (PaymentFailureResponse r) {
      onError(r.message ?? "Failed");
    });
  }

  void open({required String orderId, required int amountPaise}) {
    razor.open({
      "key": "YOUR_PUBLIC_KEY",
      "order_id": orderId,
      "amount": amountPaise,
      "name": "Marketplace",
      "description": "Order Payment",
    });
  }

  void dispose() {
    razor.clear();
  }
}

// import 'package:razorpay_flutter/razorpay_flutter.dart';

// class PaymentService {
//   late Razorpay _razorpay;

//   void init({
//     required Function(String paymentId) onSuccess,
//     required Function(String msg) onError,
//   }) {
//     _razorpay = Razorpay();

//     _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, (PaymentSuccessResponse r) {
//       onSuccess(r.paymentId ?? "");
//     });

//     _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, (PaymentFailureResponse r) {
//       onError(r.message ?? "Payment failed");
//     });
//   }

//   void openPayment({
//     required double amount,
//     required String email,
//     required String contact,
//   }) {
//     var options = {
//       "key": "YOUR_RAZORPAY_KEY",
//       "amount": (amount * 100).toInt(), // paisa
//       "name": "Your Store",
//       "description": "Order Payment",
//       "prefill": {"contact": contact, "email": email},
//     };

//     _razorpay.open(options);
//   }

//   void dispose() {
//     _razorpay.clear();
//   }
// }
