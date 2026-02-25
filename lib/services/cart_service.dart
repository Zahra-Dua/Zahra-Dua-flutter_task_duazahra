import 'package:flutter/foundation.dart';
import '../models/bundle.dart';
import '../models/cart_item.dart';

class CartService extends ChangeNotifier {
  final List<CartItem> _items = [];

  List<CartItem> get items => List.unmodifiable(_items);

  int get totalItemCount => _items.fold(0, (s, i) => s + i.quantity);

  double get totalPrice => _items.fold(0.0, (s, i) => s + i.totalPrice);

  bool isInCart(String bundleId) => _items.any((i) => i.bundle.id == bundleId);

  int quantityOf(String bundleId) {
    final idx = _items.indexWhere((i) => i.bundle.id == bundleId);
    return idx != -1 ? _items[idx].quantity : 0;
  }

  void addBundle(Bundle bundle) {
    final idx = _items.indexWhere((i) => i.bundle.id == bundle.id);
    if (idx != -1) {
      _items[idx].quantity++;
    } else {
      _items.add(CartItem(bundle: bundle));
    }
    notifyListeners();
  }

  void removeBundle(Bundle bundle) {
    final idx = _items.indexWhere((i) => i.bundle.id == bundle.id);
    if (idx != -1) {
      if (_items[idx].quantity > 1) {
        _items[idx].quantity--;
      } else {
        _items.removeAt(idx);
      }
      notifyListeners();
    }
  }

  void removeAllOf(Bundle bundle) {
    _items.removeWhere((i) => i.bundle.id == bundle.id);
    notifyListeners();
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}
