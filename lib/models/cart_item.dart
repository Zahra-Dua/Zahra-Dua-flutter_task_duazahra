import 'bundle.dart';

class CartItem {
  final Bundle bundle;
  int quantity;

  CartItem({required this.bundle, this.quantity = 1});

  double get totalPrice => bundle.price * quantity;
  String get label => '${bundle.dataLabel} / ${bundle.validDays} Days';

  CartItem copyWith({int? quantity}) =>
      CartItem(bundle: bundle, quantity: quantity ?? this.quantity);
}
