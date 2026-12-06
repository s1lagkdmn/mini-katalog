import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

import '../models/product.dart';

/// Ürün verisini assets içindeki JSON dosyasından okur (JSON simülasyonu).
class ProductRepository {
  static const String _path = 'assets/data/products.json';

  Future<List<Product>> getProducts() async {
    final String raw = await rootBundle.loadString(_path);
    final List<dynamic> list = jsonDecode(raw) as List<dynamic>;
    return list
        .map((item) => Product.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
