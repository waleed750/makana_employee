enum OrderStatus {
  newOrder(1, 'no_new_orders'),
  payOrder(2, 'no_pay_orders'),
  current(3, 'no_current_orders'),
  finished(4, 'no_finished_orders'),
  canceled(5, 'no_canceled_orders');

  static OrderStatus getStatus(int id) => OrderStatus.values.firstWhere(
        (element) => element.id == id,
        orElse: () => OrderStatus.newOrder,
      );

  final int id;
  final String emptyDescription;
  const OrderStatus(this.id, this.emptyDescription);
}
