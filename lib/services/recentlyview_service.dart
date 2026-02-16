import 'package:hive/hive.dart';

import '../modals/product_modal.dart';

class RecentlyViewedService {
  final box = Hive.box("recently_viewed");

  static const maxItems = 20;

  void add(ProductModel p) {
    final list = getAll();

    /// remove if already exists
    list.removeWhere((e) => e.id == p.id);

    /// insert at top
    list.insert(0, p);

    /// trim
    if (list.length > maxItems) {
      list.removeLast();
    }

    /// save as maps
    box.put("items", list.map((e) => e.toMap()).toList());
  }

  List<ProductModel> getAll() {
    final raw = box.get("items", defaultValue: []);

    return (raw as List)
        .map(
          (e) =>
              ProductModel.fromMap(e["id"] ?? "", Map<String, dynamic>.from(e)),
        )
        .toList();
  }
}
