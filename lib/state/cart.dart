import 'package:flutter/foundation.dart';

import '../models/product.dart';

/// Basit sepet simülasyonu. Ekstra paket kullanmadan
/// Flutter'ın kendi ChangeNotifier sınıfı ile çalışır.
class Cart extends ChangeNotifier {
  Cart._();
  static final Cart instance = Cart._();

  final List<Product> _items = [];

  List<Product> get items => List.unmodifiable(_items);
  int get count => _items.length;
  bool get isEmpty => _items.isEmpty;

  double get total => _items.fold(0, (sum, p) => sum + p.price);

  bool contains(Product product) => _items.any((p) => p.id == product.id);

  void add(Product product) {
    if (!contains(product)) {
      _items.add(product);
      notifyListeners();
    }
  }

  void remove(Product product) {
    _items.removeWhere((p) => p.id == product.id);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}
