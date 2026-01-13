import 'package:flutter/foundation.dart';
import '../models/product.dart';
import '../models/cart_item.dart';

class CartProvider extends ChangeNotifier {
  // Private list of cart items
  final Map<String, CartItem> _items = {};

  // Getter to access cart items
  Map<String, CartItem> get items => _items;

  // Get total number of items
  int get itemCount {
    int total = 0;
    _items.forEach((key, cartItem) {
      total += cartItem.quantity;
    });
    return total;
  }

  // Get total price of all items
  double get totalAmount {
    double total = 0.0;
    _items.forEach((key, cartItem) {
      total += cartItem.totalPrice;
    });
    return total;
  }

  // Get total savings
  double get totalSavings {
    double savings = 0.0;
    _items.forEach((key, cartItem) {
      savings += cartItem.product.savings * cartItem.quantity;
    });
    return savings;
  }

  // Add item to cart
  void addItem(Product product) {
    if (_items.containsKey(product.id)) {
      // Product already in cart - increase quantity
      _items[product.id]!.quantity++;
    } else {
      // New product - add to cart
      _items[product.id] = CartItem(product: product);
    }
    notifyListeners(); // Tell widgets to update!
  }

  // Remove item from cart
  void removeItem(String productId) {
    _items.remove(productId);
    notifyListeners();
  }

  // Decrease quantity
  void decreaseQuantity(String productId) {
    if (!_items.containsKey(productId)) return;

    if (_items[productId]!.quantity > 1) {
      _items[productId]!.quantity--;
    } else {
      _items.remove(productId);
    }
    notifyListeners();
  }

  // Increase quantity
  void increaseQuantity(String productId) {
    if (!_items.containsKey(productId)) return;
    _items[productId]!.quantity++;
    notifyListeners();
  }

  // Clear entire cart
  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}