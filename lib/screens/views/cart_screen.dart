import 'package:flutter/material.dart';
import 'package:flutter_application_1/controllers/cart_controller.dart';
import 'package:flutter_application_1/screens/views/order_screen.dart';
import 'package:flutter_application_1/widgets/cart_tile.dart';
import 'package:get/get.dart';

class CartScreen extends StatelessWidget {
  final c = Get.put(CartController());

  CartScreen({super.key});

  double calcTotal(docs) {
    double t = 0;
    for (var d in docs) {
      final x = d.data();
      t += x["price"] * x["qty"];
    }
    return t;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: Text(
          "My Cart",
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.w600),
        ),
        iconTheme: IconThemeData(color: Colors.black87),
      ),
      body: StreamBuilder(
        stream: c.cartStream(),
        builder: (_, snap) {
          if (!snap.hasData) {
            return Center(
              child: CircularProgressIndicator(color: Colors.blue[700]),
            );
          }

          final docs = snap.data!.docs;

          if (docs.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.shopping_cart_outlined,
                    size: 120,
                    color: Colors.grey[300],
                  ),
                  SizedBox(height: 24),
                  Text(
                    "Your cart is empty",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey[700],
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "Add items to get started",
                    style: TextStyle(fontSize: 14, color: Colors.grey[500]),
                  ),
                  SizedBox(height: 32),
                  ElevatedButton.icon(
                    onPressed: () => Get.back(),
                    icon: Icon(Icons.shopping_bag_outlined),
                    label: Text("Continue Shopping"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue[700],
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(
                        horizontal: 32,
                        vertical: 16,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 0,
                    ),
                  ),
                ],
              ),
            );
          }

          final total = calcTotal(docs);

          return Column(
            children: [
              // Items Count Header
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                color: Colors.white,
                child: Row(
                  children: [
                    Icon(
                      Icons.shopping_bag_outlined,
                      size: 20,
                      color: Colors.grey[600],
                    ),
                    SizedBox(width: 8),
                    Text(
                      "${docs.length} ${docs.length == 1 ? 'Item' : 'Items'} in Cart",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey[700],
                      ),
                    ),
                    Spacer(),
                    IconButton.outlined(
                      onPressed: () {
                        Get.defaultDialog(
                          title: "Clear Cart",
                          middleText: "Remove all items from cart?",
                          textConfirm: "Yes",
                          textCancel: "Cancel",
                          confirmTextColor: Colors.white,
                          onConfirm: () async {
                            await c.clearCart();
                            Get.back();
                          },
                        );
                      },
                      icon: Icon(Icons.clear_all),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 8),

              // Cart Items List
              Expanded(
                child: ListView.separated(
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  itemCount: docs.length,
                  separatorBuilder: (_, __) => SizedBox(height: 12),
                  itemBuilder: (_, index) => CartItemTile(docs[index]),
                ),
              ),

              // Bottom Section
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 10,
                      offset: Offset(0, -2),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // Price Breakdown
                    Padding(
                      padding: EdgeInsets.fromLTRB(20, 20, 20, 12),
                      child: Column(
                        children: [
                          _buildPriceRow("Subtotal", total, isRegular: true),
                          SizedBox(height: 8),
                          _buildPriceRow(
                            "Delivery Fee",
                            0,
                            isRegular: true,
                            isFree: true,
                          ),
                          SizedBox(height: 12),
                          Divider(height: 1),
                          SizedBox(height: 12),
                          _buildPriceRow("Total", total, isRegular: false),
                        ],
                      ),
                    ),

                    // Checkout Button
                    Padding(
                      padding: EdgeInsets.fromLTRB(20, 0, 20, 20),
                      child: SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: ElevatedButton(
                          onPressed: () {
                            Get.to(() => CheckoutScreen());
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue[700],
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "Proceed to Checkout",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              SizedBox(width: 8),
                              Icon(Icons.arrow_forward, size: 20),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildPriceRow(
    String label,
    double amount, {
    required bool isRegular,
    bool isFree = false,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: isRegular ? 15 : 18,
            fontWeight: isRegular ? FontWeight.w500 : FontWeight.w700,
            color: isRegular ? Colors.grey[700] : Colors.black87,
          ),
        ),
        if (isFree)
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.green[50],
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              "FREE",
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Colors.green[700],
              ),
            ),
          )
        else
          Text(
            "₹ ${amount.toStringAsFixed(2)}",
            style: TextStyle(
              fontSize: isRegular ? 15 : 20,
              fontWeight: isRegular ? FontWeight.w600 : FontWeight.w700,
              color: isRegular ? Colors.black87 : Colors.blue[700],
            ),
          ),
      ],
    );
  }
}
