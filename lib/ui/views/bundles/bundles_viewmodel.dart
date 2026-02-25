import 'package:stacked/stacked.dart';
import 'package:stacked_services/stacked_services.dart';
import '../../../app/app.locator.dart';
import '../../../app/app.router.dart';
import '../../../models/bundle.dart';
import '../../../services/cart_service.dart';

enum FilterType { all, standard, unlimited }

class BundlesViewModel extends BaseViewModel {
  final _cart = locator<CartService>();
  final _nav = locator<NavigationService>();

  CartService get cartService => _cart;

  FilterType _filter = FilterType.all;
  FilterType get selectedFilter => _filter;

  final List<Bundle> _allBundles = const [
    Bundle(
        id: 'b1',
        dataGB: 3,
        validDays: 30,
        price: 2.99,
        type: BundleType.standard),
    Bundle(
        id: 'b2',
        dataGB: 5,
        validDays: 7,
        price: 3.50,
        type: BundleType.standard),
    Bundle(
        id: 'b3',
        dataGB: 5,
        validDays: 15,
        price: 3.99,
        type: BundleType.standard),
    Bundle(
        id: 'b4',
        dataGB: 5,
        validDays: 30,
        price: 4.25,
        type: BundleType.standard),
    Bundle(
        id: 'b5',
        dataGB: 10,
        validDays: 10,
        price: 5.50,
        type: BundleType.standard),
    Bundle(
        id: 'b6',
        dataGB: 10,
        validDays: 15,
        price: 5.75,
        type: BundleType.standard),
    Bundle(
        id: 'b7',
        dataGB: 20,
        validDays: 30,
        price: 7.48,
        type: BundleType.standard),
    Bundle(
        id: 'b8',
        dataGB: 0,
        validDays: 10,
        price: 5.50,
        type: BundleType.unlimited,
        isUnlimited: true),
  ];

  final List<RegionalPlan> regionalPlans = const [
    RegionalPlan(
        name: 'EuroConnect',
        dataLabel: '1 GB',
        validDays: 7,
        price: 2.51,
        supportedCountries: 32),
    RegionalPlan(
        name: 'Global Unlimited',
        dataLabel: 'Unlimited',
        validDays: 1,
        price: 2.99,
        supportedCountries: 34),
    RegionalPlan(
        name: 'EuroLink',
        dataLabel: '1 GB',
        validDays: 7,
        price: 2.52,
        supportedCountries: 34),
    RegionalPlan(
        name: 'worldisyours',
        dataLabel: '1 GB',
        validDays: 1,
        price: 3.00,
        supportedCountries: 57),
  ];

  List<Bundle> get filteredBundles {
    switch (_filter) {
      case FilterType.standard:
        return _allBundles.where((b) => b.type == BundleType.standard).toList();
      case FilterType.unlimited:
        return _allBundles
            .where((b) => b.type == BundleType.unlimited)
            .toList();
      case FilterType.all:
        return _allBundles;
    }
  }

  void setFilter(FilterType f) {
    _filter = f;
    notifyListeners();
  }

  void addToCart(Bundle b) {
    _cart.addBundle(b);
    notifyListeners();
  }

  void removeFromCart(Bundle b) {
    _cart.removeBundle(b);
    notifyListeners();
  }

  void removeAllOf(Bundle b) {
    _cart.removeAllOf(b);
    notifyListeners();
  }

  int quantityOf(String id) => _cart.quantityOf(id);
  bool isInCart(String id) => _cart.isInCart(id);

  double get totalPrice => _cart.totalPrice;
  int get cartCount => _cart.totalItemCount;

  // Navigate to dedicated cart screen
  void goToCart() => _nav.navigateToCartView();
}
