import 'package:flutter/foundation.dart';

import '../models/cart_item.dart';
import '../models/product.dart';

class CartProvider extends ChangeNotifier {
  final Map<String, CartItem> _items = {};

  Map<String, CartItem> get items => Map.unmodifiable(_items);

  int get totalItems {
    return _items.values.fold(0, (sum, item) => sum + item.quantity);
  }

  double get subtotal {
    return _items.values.fold(0, (sum, item) => sum + item.lineTotal);
  }

  bool get hasDiscount => subtotal > 2000;

  double get discount => hasDiscount ? subtotal * 0.10 : 0;

  double get finalTotal => subtotal - discount;

  void addToCart(Product product) {
    if (_items.containsKey(product.id)) {
      _items[product.id]!.quantity++;
    } else {
      _items[product.id] = CartItem(product: product);
    }

    notifyListeners();
  }

  void increaseQuantity(String productId) {
    final item = _items[productId];

    if (item != null) {
      item.quantity++;
      notifyListeners();
    }
  }

  void decreaseQuantity(String productId) {
    final item = _items[productId];

    if (item == null) return;

    if (item.quantity > 1) {
      item.quantity--;
    } else {
      _items.remove(productId);
    }

    notifyListeners();
  }

  void removeFromCart(String productId) {
    _items.remove(productId);
    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}