import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../controllers/home_controller.dart';

class HomeCategoryRow extends StatelessWidget {
  final c = Get.find<HomeController>();

  final cats = ["All", "Fashion", "Shoes", "Electronics", "Men", "Women"];

  HomeCategoryRow({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 70,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: cats.length,
        itemBuilder: (_, i) {
          return Obx(
            () => GestureDetector(
              onTap: () => c.category.value = cats[i],
              child: Container(
                width: 90,
                margin: EdgeInsets.all(6),
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: c.category.value == cats[i]
                      ? Colors.blue.shade50
                      : Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Center(child: Text(cats[i])),
              ),
            ),
          );
        },
      ),
    );
  }
}
