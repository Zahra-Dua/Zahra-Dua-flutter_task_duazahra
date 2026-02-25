import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';
import '../../../app/app.locator.dart';
import '../../../models/bundle.dart';
import '../../../models/cart_item.dart';
import '../../../services/cart_service.dart';

class CartViewModel extends BaseViewModel {
  final _cart = locator<CartService>();
  final _nav = locator<NavigationService>();

  CartService get cartService => _cart;

  List<CartItem> get items => _cart.items;

  double get totalPrice => _cart.totalPrice;
  int get totalCount => _cart.totalItemCount;

  void add(Bundle b) {
    _cart.addBundle(b);
    notifyListeners();
  }

  void remove(Bundle b) {
    _cart.removeBundle(b);
    notifyListeners();
  }

  void deleteAll(Bundle b) {
    _cart.removeAllOf(b);
    notifyListeners();
  }

  void goBack() => _nav.back();
  void checkout() {/* TODO */}
}
