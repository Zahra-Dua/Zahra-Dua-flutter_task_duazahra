class Bundle {
  final String id;
  final int dataGB;
  final int validDays;
  final double price;
  final BundleType type;
  final bool isUnlimited;

  const Bundle({
    required this.id,
    required this.dataGB,
    required this.validDays,
    required this.price,
    required this.type,
    this.isUnlimited = false,
  });

  String get dataLabel => isUnlimited ? 'Unlimited' : '$dataGB GB';
  String get validLabel => '$validDays days';
  String get priceLabel => 'USD ${price.toStringAsFixed(2)}';
  String get shortLabel => '${dataLabel} / $validDays Days';
}

enum BundleType { standard, unlimited }

class RegionalPlan {
  final String name;
  final String dataLabel;
  final int validDays;
  final double price;
  final int supportedCountries;

  const RegionalPlan({
    required this.name,
    required this.dataLabel,
    required this.validDays,
    required this.price,
    required this.supportedCountries,
  });

  String get priceLabel => 'USD ${price.toStringAsFixed(2)}';
}
