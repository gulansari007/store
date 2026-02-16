import 'package:flutter/material.dart';
import 'package:flutter_application_1/controllers/order_controller.dart';
import 'package:get/get.dart';

class CheckoutScreen extends GetView<OrderController> {
  CheckoutScreen({super.key});

  final address = TextEditingController();
  final payment = "COD".obs;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.grey[900]),
          onPressed: () => Get.back(),
        ),
        title: Text(
          "Checkout",
          style: TextStyle(
            color: Colors.grey[900],
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Container(color: Colors.grey[200], height: 1),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Delivery Address Section
                  _buildSectionHeader(
                    icon: Icons.location_on,
                    title: "Delivery Address",
                    iconColor: Color(0xFFEF4444),
                  ),
                  SizedBox(height: 12),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.grey[200]!),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.03),
                          blurRadius: 10,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: TextField(
                      controller: address,
                      maxLines: 4,
                      style: TextStyle(fontSize: 15, color: Colors.grey[800]),
                      decoration: InputDecoration(
                        hintText: "Enter your complete delivery address...",
                        hintStyle: TextStyle(
                          color: Colors.grey[400],
                          fontSize: 14,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                        filled: true,
                        fillColor: Colors.white,
                        contentPadding: EdgeInsets.all(16),
                      ),
                    ),
                  ),

                  SizedBox(height: 24),

                  // Payment Method Section
                  _buildSectionHeader(
                    icon: Icons.payment,
                    title: "Payment Method",
                    iconColor: Color(0xFF10B981),
                  ),
                  SizedBox(height: 12),
                  Obx(
                    () => Column(
                      children: [
                        _buildPaymentOption(
                          value: "COD",
                          title: "Cash on Delivery",
                          subtitle: "Pay when you receive",
                          icon: Icons.money,
                          iconColor: Color(0xFF10B981),
                        ),
                        SizedBox(height: 12),
                        _buildPaymentOption(
                          value: "Online",
                          title: "Online Payment",
                          subtitle: "Pay now securely",
                          icon: Icons.credit_card,
                          iconColor: Color(0xFF6366F1),
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 24),

                  // Order Summary (Optional - you can remove if not needed)
                  _buildOrderSummary(),
                ],
              ),
            ),
          ),

          // Bottom Action Bar
          _buildBottomActionBar(context),
        ],
      ),
    );
  }

  Widget _buildSectionHeader({
    required IconData icon,
    required String title,
    required Color iconColor,
  }) {
    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: iconColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, size: 20, color: iconColor),
        ),
        SizedBox(width: 12),
        Text(
          title,
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.bold,
            color: Colors.grey[900],
          ),
        ),
      ],
    );
  }

  Widget _buildPaymentOption({
    required String value,
    required String title,
    required String subtitle,
    required IconData icon,
    required Color iconColor,
  }) {
    final isSelected = payment.value == value;

    return GestureDetector(
      onTap: () => payment.value = value,
      child: AnimatedContainer(
        duration: Duration(milliseconds: 200),
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? iconColor : Colors.grey[200]!,
            width: isSelected ? 2 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: isSelected
                  ? iconColor.withOpacity(0.1)
                  : Colors.black.withOpacity(0.03),
              blurRadius: isSelected ? 12 : 10,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: iconColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: iconColor, size: 24),
            ),
            SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey[900],
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(fontSize: 13, color: Colors.grey[500]),
                  ),
                ],
              ),
            ),
            AnimatedContainer(
              duration: Duration(milliseconds: 200),
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? iconColor : Colors.grey[300]!,
                  width: 2,
                ),
                color: isSelected ? iconColor : Colors.transparent,
              ),
              child: isSelected
                  ? Icon(Icons.check, size: 16, color: Colors.white)
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderSummary() {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Icon(Icons.info_outline, size: 20, color: Color(0xFF6366F1)),
              SizedBox(width: 8),
              Text(
                "Order Information",
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[900],
                ),
              ),
            ],
          ),
          SizedBox(height: 12),
          Divider(height: 1, color: Colors.grey[200]),
          SizedBox(height: 12),
          Row(
            children: [
              Icon(
                Icons.local_shipping_outlined,
                size: 18,
                color: Colors.grey[600],
              ),
              SizedBox(width: 8),
              Text(
                "Delivery in 3-5 business days",
                style: TextStyle(fontSize: 13, color: Colors.grey[600]),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBottomActionBar(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 20,
            offset: Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Terms and conditions
            Row(
              children: [
                Icon(Icons.check_circle, size: 16, color: Color(0xFF10B981)),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    "By placing order, you agree to our Terms & Conditions",
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            // Place Order Button
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed: () async {
                  if (address.text.trim().isEmpty) {
                    Get.snackbar(
                      "Address Required",
                      "Please enter your delivery address",
                      backgroundColor: Colors.red[100],
                      colorText: Colors.red[900],
                      icon: Icon(Icons.warning, color: Colors.red[900]),
                      snackPosition: SnackPosition.TOP,
                    );
                    return;
                  }

                  if (payment.value == "COD") {
                    controller.placeOrder(
                      address: address.text,
                      paymentMethod: "COD",
                    );
                  } else {
                    final cartSnap = await controller.cart.cartRef.get();
                    double total = 0;

                    for (var d in cartSnap.docs) {
                      final data = d.data() as Map<String, dynamic>?;
                      if (data != null) {
                        final price = (data["price"] ?? 0) as num;
                        final quantity = (data["quantity"] ?? 0) as num;
                        total += price * quantity;
                      }
                    }

                    controller.payOnline(total: total, address: address.text);
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF6366F1),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  shadowColor: Color(0xFF6366F1).withOpacity(0.4),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.shopping_bag, size: 20),
                    SizedBox(width: 12),
                    Text(
                      "Place Order",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
