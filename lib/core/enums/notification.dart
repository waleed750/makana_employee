enum Notification {
  blockUser(-1),
  addNewOrder(2),
  acceptOrder(3),
  paymentOrder(4),
  finishOrder(5),
  cancelOrder(6),
  notifyFromDashboard(7),
  addRateToSalon(8),
  chatMessage(9),
  activeSalon(10),
  other(0);

  static Notification getById(int id) {
    return values.firstWhere((element) => element.id == id, orElse: () => other);
  }

  final int id;
  const Notification(this.id);
}
