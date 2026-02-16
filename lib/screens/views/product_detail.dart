import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/controllers/cart_controller.dart';
import 'package:flutter_application_1/controllers/order_controller.dart';
import 'package:flutter_application_1/modals/product_modal.dart';
import 'package:flutter_application_1/services/recentlyview_service.dart';
import 'package:flutter_application_1/utils/auth_require.dart';
import 'package:get/get.dart';

class ProductDetailScreen extends StatelessWidget {
  final ProductModel product;
  final cart = Get.put(CartController());
  final c = Get.put(OrderController());

  static final _seenIds = <String>{};
  final currentImageIndex = 0.obs;

  ProductDetailScreen(this.product, {super.key});

  @override
  Widget build(BuildContext context) {
    if (!_seenIds.contains(product.id)) {
      RecentlyViewedService().add(product);
      _seenIds.add(product.id);
    }

    return Scaffold(
      backgroundColor: Colors.white,
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Container(
          margin: EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 8),
            ],
          ),
          child: IconButton(
            icon: Icon(Icons.arrow_back, color: Colors.black87),
            onPressed: () => Get.back(),
          ),
        ),
        actions: [
          Container(
            margin: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 8),
              ],
            ),
            child: IconButton(
              icon: Icon(Icons.favorite_border, color: Colors.black87),
              onPressed: () {},
            ),
          ),
          Container(
            margin: EdgeInsets.only(right: 8, top: 8, bottom: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 8),
              ],
            ),
            child: IconButton(
              icon: Icon(Icons.share_outlined, color: Colors.black87),
              onPressed: () {},
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          /// Image Gallery
          Stack(
            children: [
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.45,
                child: PageView.builder(
                  itemCount: product.images.length,
                  onPageChanged: (index) {
                    currentImageIndex.value = index;
                  },
                  itemBuilder: (_, index) {
                    return Container(
                      color: Colors.grey[50],
                      child: Image.network(
                        product.images[index],
                        fit: BoxFit.contain,
                        errorBuilder: (_, __, ___) => Center(
                          child: Icon(
                            Icons.image_outlined,
                            size: 80,
                            color: Colors.grey[400],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),

              // Image Indicator
              if (product.images.length > 1)
                Positioned(
                  bottom: 16,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: Obx(
                      () => Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.6),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          "${currentImageIndex.value + 1}/${product.images.length}",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),

          /// Product Details (Scrollable)
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Category Badge
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.blue[50],
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            product.category ?? "Product",
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Colors.blue[700],
                            ),
                          ),
                        ),

                        SizedBox(height: 12),

                        // Product Title
                        Text(
                          product.title,
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w700,
                            color: Colors.black87,
                            height: 1.3,
                          ),
                        ),

                        SizedBox(height: 12),

                        // Rating & Reviews (if available)
                        Row(
                          children: [
                            Icon(
                              Icons.star,
                              size: 20,
                              color: Colors.amber[700],
                            ),
                            SizedBox(width: 4),
                            Text(
                              "4.5",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Colors.black87,
                              ),
                            ),
                            SizedBox(width: 4),
                            Text(
                              "(120 reviews)",
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: 20),

                        // Price Section
                        Container(
                          padding: EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.green[50],
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: Colors.green[200]!,
                              width: 1,
                            ),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.local_offer,
                                color: Colors.green[700],
                                size: 20,
                              ),
                              SizedBox(width: 8),
                              Text(
                                "₹ ${product.price.toStringAsFixed(0)}",
                                style: TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.w800,
                                  color: Colors.green[700],
                                ),
                              ),
                              Spacer(),
                              if (product.stock > 0)
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    "In Stock",
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.green[700],
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),

                        SizedBox(height: 24),

                        // Description Header
                        Text(
                          "Description",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: Colors.black87,
                          ),
                        ),

                        SizedBox(height: 12),

                        // Description Text
                        Text(
                          product.description,
                          style: TextStyle(
                            fontSize: 15,
                            height: 1.6,
                            color: Colors.grey[700],
                          ),
                        ),

                        SizedBox(height: 24),

                        // Features Section (Optional)
                        _buildInfoCard(
                          icon: Icons.verified_user_outlined,
                          title: "Secure Payment",
                          subtitle: "100% secure transactions",
                        ),

                        SizedBox(height: 12),

                        _buildInfoCard(
                          icon: Icons.local_shipping_outlined,
                          title: "Free Delivery",
                          subtitle: "On orders above ₹499",
                        ),

                        SizedBox(height: 12),

                        _buildInfoCard(
                          icon: Icons.replay_outlined,
                          title: "Easy Returns",
                          subtitle: "7 days return policy",
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          /// Bottom Action Buttons
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 12,
                  offset: Offset(0, -2),
                ),
              ],
            ),
            child: Row(
              children: [
                // Add to Cart Button
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      if (!requireLogin()) return;
                      cart.addToCart(
                        productId: product.id,
                        title: product.title,
                        price: product.price,
                        image: product.images.isNotEmpty
                            ? product.images.first
                            : "",
                        sellerId: product.sellerId,
                      );

                      // Show success snackbar
                      Get.snackbar(
                        "Added to Cart",
                        product.title,
                        backgroundColor: Colors.green[100],
                        colorText: Colors.green[900],
                        icon: Icon(
                          Icons.check_circle,
                          color: Colors.green[700],
                        ),
                        snackPosition: SnackPosition.BOTTOM,
                        margin: EdgeInsets.all(16),
                        duration: Duration(seconds: 2),
                      );
                    },
                    icon: Icon(Icons.shopping_cart_outlined),
                    label: Text(
                      "Add to Cart",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.blue[700],
                      side: BorderSide(color: Colors.blue[700]!, width: 2),
                      padding: EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),

                SizedBox(width: 12),

                // Buy Now Button
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () async {
                      if (!requireLogin()) return;

                      final orderRef = FirebaseFirestore.instance
                          .collection("orders")
                          .doc();

                      final sellerDoc = await FirebaseFirestore.instance
                          .collection("sellers")
                          .doc(product.sellerId)
                          .get();

                      final sellerAccountId = sellerDoc["razorpayAccountId"];

                      c.startCheckout(
                        orderId: orderRef.id,
                        total: product.price,
                        sellerAccountId: sellerAccountId,
                      );
                    },
                    icon: Icon(Icons.shopping_bag),
                    label: Text(
                      "Buy Now",
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue[700],
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.blue[50],
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: Colors.blue[700], size: 24),
          ),
          SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
              SizedBox(height: 2),
              Text(
                subtitle,
                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
