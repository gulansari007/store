import 'package:flutter/material.dart';
import 'package:flutter_application_1/controllers/home_controller.dart';
import 'package:flutter_application_1/modals/product_modal.dart';
import 'package:flutter_application_1/widgets/card_widget.dart';
import 'package:flutter_application_1/widgets/homebanner_widget.dart';
import 'package:flutter_application_1/widgets/homecategory_widget.dart';
import 'package:flutter_application_1/widgets/homestrip_widget.dart';
import 'package:flutter_application_1/widgets/recently_widget.dart';
import 'package:flutter_application_1/widgets/skelet_widget.dart';
import 'package:get/get.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final c = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        toolbarHeight: 70,
        title: _SearchBar(),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.notifications_outlined),
            color: Colors.black87,
          ),
          SizedBox(width: 4),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: c.refresh,
        color: Colors.blue[700],
        child: CustomScrollView(
          slivers: [
            // Spacing
            SliverToBoxAdapter(child: SizedBox(height: 8)),

            // Banner Carousel
            SliverToBoxAdapter(child: HomeBannerCarousel()),

            SliverToBoxAdapter(child: SizedBox(height: 16)),

            // Categories
            SliverToBoxAdapter(child: HomeCategoryRow()),

            SliverToBoxAdapter(child: SizedBox(height: 16)),

            // Recently Viewed
            SliverToBoxAdapter(child: RecentlyViewedStrip()),

            SliverToBoxAdapter(child: SizedBox(height: 16)),

            /// 🔥 DEALS SECTION
            SliverToBoxAdapter(
              child: _SectionHeader(
                title: "Flash Deals",
                icon: Icons.local_fire_department,
                iconColor: Colors.orange[700]!,
                onSeeAll: () {},
              ),
            ),

            SliverToBoxAdapter(
              child: SizedBox(
                height: 240,
                child: StreamBuilder<List<ProductModel>>(
                  stream: c.dealsStream(),
                  builder: (_, snap) {
                    if (!snap.hasData) return ProductGridSkeleton();

                    if (snap.data!.isEmpty) {
                      return _EmptyState(
                        icon: Icons.local_offer_outlined,
                        message: "No deals available",
                      );
                    }

                    return HomeDealsStrip(products: snap.data!);
                  },
                ),
              ),
            ),

            SliverToBoxAdapter(child: SizedBox(height: 24)),

            /// RECOMMENDED SECTION
            SliverToBoxAdapter(
              child: _SectionHeader(
                title: "Recommended for You",
                icon: Icons.favorite_outline,
                iconColor: Colors.pink[700]!,
              ),
            ),

            SliverToBoxAdapter(child: SizedBox(height: 8)),

            /// 🔥 PRODUCTS GRID
            StreamBuilder<List<ProductModel>>(
              stream: c.productsStream(),
              builder: (_, snap) {
                if (snap.connectionState == ConnectionState.waiting) {
                  return SliverToBoxAdapter(child: ProductGridSkeleton());
                }

                if (snap.hasError) {
                  return SliverToBoxAdapter(
                    child: _ErrorState(
                      message: "Something went wrong",
                      onRetry: c.refresh,
                    ),
                  );
                }

                final list = snap.data ?? [];

                if (list.isEmpty) {
                  return SliverToBoxAdapter(
                    child: _EmptyState(
                      icon: Icons.shopping_bag_outlined,
                      message: "No products found",
                    ),
                  );
                }

                return SliverPadding(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  sliver: SliverGrid(
                    delegate: SliverChildBuilderDelegate(
                      (_, i) => ProductCard(list[i]),
                      childCount: list.length,
                    ),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: .70,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                    ),
                  ),
                );
              },
            ),

            // Bottom spacing
            SliverToBoxAdapter(child: SizedBox(height: 20)),
          ],
        ),
      ),
    );
  }
}

class _SearchBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(24),
      ),
      child: TextField(
        readOnly: true,
        onTap: () => Get.toNamed("/search"),
        decoration: InputDecoration(
          hintText: "Search products, brands...",
          hintStyle: TextStyle(color: Colors.grey[500], fontSize: 15),
          prefixIcon: Icon(Icons.search, color: Colors.grey[600], size: 22),
          suffixIcon: Container(
            margin: EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: Colors.blue[700],
              borderRadius: BorderRadius.circular(20),
            ),
            child: Icon(Icons.tune, color: Colors.white, size: 20),
          ),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color iconColor;
  final VoidCallback? onSeeAll;

  const _SectionHeader({
    required this.title,
    required this.icon,
    required this.iconColor,
    this.onSeeAll,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: iconColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, size: 20, color: iconColor),
          ),
          SizedBox(width: 10),
          Text(
            title,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Colors.black87,
            ),
          ),
          Spacer(),
          if (onSeeAll != null)
            TextButton(
              onPressed: onSeeAll,
              child: Row(
                children: [
                  Text(
                    "See All",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Colors.blue[700],
                    ),
                  ),
                  SizedBox(width: 4),
                  Icon(
                    Icons.arrow_forward_ios,
                    size: 12,
                    color: Colors.blue[700],
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  final IconData icon;
  final String message;

  const _EmptyState({required this.icon, required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 80, color: Colors.grey[300]),
            SizedBox(height: 16),
            Text(
              message,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _ErrorState({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, size: 80, color: Colors.red[300]),
            SizedBox(height: 16),
            Text(
              message,
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[700],
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: onRetry,
              icon: Icon(Icons.refresh),
              label: Text("Try Again"),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue[700],
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
