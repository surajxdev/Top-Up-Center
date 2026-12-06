/// One purchasable option, e.g. "310 Diamonds" for Rs 270.
class TopUpPackage {
  const TopUpPackage({
    required this.id,
    required this.label,
    required this.priceNpr,
    this.popular = false,
  });

  final String id;
  final String label;
  final int priceNpr;
  final bool popular;
}
