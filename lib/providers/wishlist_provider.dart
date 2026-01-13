import 'package:flutter/foundation.dart';
import '../models/product.dart';

class WishlistProvider extends ChangeNotifier {
  final Set<String> _wishlistItems = {};

  Set<String> get wishlistItems => _wishlistItems;

  bool isInWishlist(String productId) {
    return _wishlistItems.contains(productId);
  }

  void toggleWishlist(String productId) {
    if (_wishlistItems.contains(productId)) {
      _wishlistItems.remove(productId);
    } else {
      _wishlistItems.add(productId);
    }
    notifyListeners();
  }

  int get itemCount => _wishlistItems.length;

  void clearWishlist() {
    _wishlistItems.clear();
    notifyListeners();
  }
}