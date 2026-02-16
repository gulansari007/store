import 'package:flutter/material.dart';
import 'package:flutter_application_1/modals/product_modal.dart';
import 'package:flutter_application_1/screens/views/product_detail.dart';
import 'package:get/get.dart';

class ProductCard extends StatelessWidget {
  final ProductModel product;

  const ProductCard(this.product, {super.key});

  @override
  Widget build(BuildContext context) {
    // Calculate discount percentage if applicable
    final hasDiscount = product.price > product.price;
    final discountPercent = hasDiscount
        ? (((product.price - product.price) / product.price) * 100).round()
        : 0;

    return GestureDetector(
      onTap: () => Get.to(() => ProductDetailScreen(product)),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 8,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image Container
            Expanded(
              child: Stack(
                children: [
                  // Product Image
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(16),
                      ),
                      color: Colors.grey[100],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(16),
                      ),
                      child: Image.network(
                        product.images.isNotEmpty
                            ? product.images.first
                            : "https://via.placeholder.com/150",
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => Center(
                          child: Icon(
                            Icons.image_outlined,
                            size: 50,
                            color: Colors.grey[400],
                          ),
                        ),
                        loadingBuilder: (_, child, loadingProgress) {
                          if (loadingProgress == null) return child;
                          return Center(
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.blue[700],
                            ),
                          );
                        },
                      ),
                    ),
                  ),

                  // Discount Badge
                  if (hasDiscount)
                    Positioned(
                      top: 8,
                      left: 8,
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.red[600],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          "$discountPercent% OFF",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),

                  // Wishlist Button
                  Positioned(
                    top: 8,
                    right: 8,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 4,
                          ),
                        ],
                      ),
                      child: IconButton(
                        padding: EdgeInsets.all(6),
                        constraints: BoxConstraints(),
                        onPressed: () {
                          // Add to wishlist logic
                        },
                        icon: Icon(
                          Icons.favorite_border,
                          size: 18,
                          color: Colors.grey[700],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Product Details
            Padding(
              padding: EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Product Title
                  Text(
                    product.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                      height: 1.3,
                    ),
                  ),

                  SizedBox(height: 6),

                  // Rating (if available)
                  // Row(
                  //   children: [
                  //     Icon(Icons.star, size: 14, color: Colors.amber[700]),
                  //     SizedBox(width: 4),
                  //     Text(
                  //       "$product",
                  //       style: TextStyle(
                  //         fontSize: 12,
                  //         fontWeight: FontWeight.w600,
                  //         color: Colors.grey[700],
                  //       ),
                  //     ),
                  //     SizedBox(width: 4),
                  //     Text(
                  //       "(${'product ?? 0'})",
                  //       style: TextStyle(fontSize: 11, color: Colors.grey[500]),
                  //     ),
                  //   ],
                  // ),
                  SizedBox(height: 8),

                  // Price Section
                  Row(
                    children: [
                      // Current Price
                      Text(
                        "₹${product.price.toStringAsFixed(0)}",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: Colors.blue[700],
                        ),
                      ),

                      SizedBox(width: 6),

                      // Original Price (if discount)
                      if (hasDiscount)
                        Text(
                          "₹${product.price.toStringAsFixed(0)}",
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[500],
                            decoration: TextDecoration.lineThrough,
                          ),
                        ),
                    ],
                  ),

                  // Stock Badge (optional)
                  if (product.stock < 10)
                    Padding(
                      padding: EdgeInsets.only(top: 6),
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: product.stock > 0
                              ? Colors.orange[50]
                              : Colors.red[50],
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          product.stock > 0
                              ? "Only ${product.stock} left"
                              : "Out of stock",
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: product.stock > 0
                                ? Colors.orange[800]
                                : Colors.red[800],
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
