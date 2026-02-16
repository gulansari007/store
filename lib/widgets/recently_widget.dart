import 'package:flutter/material.dart';
import 'package:flutter_application_1/services/recentlyview_service.dart';

import '../widgets/card_widget.dart';

class RecentlyViewedStrip extends StatelessWidget {
  final recent = RecentlyViewedService();

  RecentlyViewedStrip({super.key});

  @override
  Widget build(BuildContext context) {
    final list = recent.getAll();

    if (list.isEmpty) return SizedBox();

    return Container(
      margin: EdgeInsets.only(top: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                Icon(Icons.history, size: 20, color: Colors.grey[700]),
                SizedBox(width: 8),
                Text(
                  "Recently Viewed",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[900],
                  ),
                ),
                Spacer(),
                Text(
                  "${list.length} item${list.length > 1 ? 's' : ''}",
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey[500],
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),

          // Horizontal List
          SizedBox(
            height: 200,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 12),
              itemCount: list.length,
              itemBuilder: (_, i) => Padding(
                padding: EdgeInsets.only(left: 4, right: 4),
                child: _buildCompactProductCard(list[i]),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCompactProductCard(dynamic product) {
    return Container(
      width: 140,
      margin: EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 8,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Product Image with overlay badge
            Stack(
              children: [
                Container(
                  height: 120,
                  width: double.infinity,
                  color: Colors.grey[100],
                  child: ProductCard(product), // Your existing card widget
                ),
                Positioned(
                  top: 6,
                  right: 6,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.6),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.remove_red_eye,
                          size: 10,
                          color: Colors.white,
                        ),
                        SizedBox(width: 3),
                        Text(
                          "Viewed",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 9,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
