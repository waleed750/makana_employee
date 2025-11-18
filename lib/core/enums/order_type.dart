enum OrderType {
  manService._(1),
  womenService._(2),
  manOffer._(3),
  womenOffer._(4),
  packageMan._(5),
  packageWomen._(6);

  static OrderType getType(int id) => OrderType.values.firstWhere(
        (element) => element.id == id,
        orElse: () => OrderType.manService,
      );

  final int id;
  const OrderType._(this.id);
}
