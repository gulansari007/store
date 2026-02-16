import 'package:flutter/material.dart';

import '../../../modals/product_modal.dart';
import '../../../widgets/card_widget.dart';

class HomeDealsStrip extends StatelessWidget {
  final List<ProductModel> products;

  const HomeDealsStrip({super.key, required this.products});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: products.length,
      itemBuilder: (_, i) =>
          SizedBox(width: 160, child: ProductCard(products[i])),
    );
  }
}
