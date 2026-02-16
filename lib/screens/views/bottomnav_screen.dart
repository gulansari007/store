import 'package:flutter/material.dart';
import 'package:flutter_application_1/controllers/bottomnav_controller.dart';
import 'package:flutter_application_1/screens/seller/seller_dash.dart';
import 'package:flutter_application_1/screens/views/cart_screen.dart';
import 'package:flutter_application_1/screens/views/home_screen.dart';
import 'package:flutter_application_1/screens/views/order_history.dart';
import 'package:flutter_application_1/screens/views/profile_screen.dart';
import 'package:get/get.dart';

class MainNavScreen extends StatelessWidget {
  MainNavScreen({super.key});

  final c = Get.put(MainNavController());

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      /* -------- PAGES -------- */

      final pages = [
        HomeScreen(),
        CartScreen(),
        OrderHistoryScreen(),
        if (c.role.value == "seller") SellerDashboardScreen(),
        ProfileScreen(),
      ];

      /* -------- NAV ITEMS -------- */

      final items = [
        _NavItem(
          icon: Icons.store_outlined,
          activeIcon: Icons.store,
          label: "Store",
          count: 0,
        ),
        _NavItem(
          icon: Icons.shopping_cart_outlined,
          activeIcon: Icons.shopping_cart,
          label: "Cart",
          count: c.cartCount.value,
        ),
        _NavItem(
          icon: Icons.receipt_long_outlined,
          activeIcon: Icons.receipt_long,
          label: "Orders",
          count: c.orderCount.value,
        ),
        if (c.role.value == "seller")
          _NavItem(
            icon: Icons.sell_outlined,
            activeIcon: Icons.sell,
            label: "Seller",
            count: 0,
          ),
        _NavItem(
          icon: Icons.person_outline,
          activeIcon: Icons.person,
          label: "Profile",
          count: 0,
        ),
      ];

      /* -------- SAFE INDEX -------- */

      final safeIndex = c.index.value.clamp(0, pages.length - 1);

      return Scaffold(
        body: IndexedStack(index: safeIndex, children: pages),
        bottomNavigationBar: Container(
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
          child: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: List.generate(
                  items.length,
                  (index) => _buildNavItem(
                    item: items[index],
                    isActive: safeIndex == index,
                    onTap: () => c.change(index),
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    });
  }

  Widget _buildNavItem({
    required _NavItem item,
    required bool isActive,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: AnimatedContainer(
          duration: Duration(milliseconds: 200),
          padding: EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: isActive
                ? Colors.blue[700]!.withOpacity(0.1)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Icon(
                    isActive ? item.activeIcon : item.icon,
                    color: isActive ? Colors.blue[700] : Colors.grey[600],
                    size: 26,
                  ),
                  if (item.count > 0)
                    Positioned(
                      right: -8,
                      top: -4,
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: item.count > 9 ? 5 : 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.red[600],
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: Colors.white, width: 1.5),
                        ),
                        constraints: BoxConstraints(minWidth: 18),
                        child: Text(
                          item.count > 99 ? '99+' : '${item.count}',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            height: 1,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                ],
              ),
              SizedBox(height: 4),
              Text(
                item.label,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
                  color: isActive ? Colors.blue[700] : Colors.grey[600],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  final int count;

  _NavItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
    required this.count,
  });
}
