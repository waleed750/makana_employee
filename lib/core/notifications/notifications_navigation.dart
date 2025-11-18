part of 'firebase_messaging_helper.dart';

class NotificationNavigationHelper {
  static final context = Go.navigatorKey.currentContext;
  static void handleReceivedNotification(Notification? type, Map<String, dynamic> data) {
    log("Notification FCM Data: $data");
    final orderId = int.parse(data['orderId'] ?? '0');
    final orderType = OrderType.getType(int.parse(data['orderType'] ?? '0'));
    switch (type) {
      case Notification.blockUser:
        if (context != null) Utils.unAuthFunc(context!);
        break;
      case Notification.addNewOrder:
        final order = OrderModel(id: orderId, orderType: orderType);
        Go.offAllNamed(NamedRoutes.home, arguments: {"homeIndex": 0});
        Go.toNamed(NamedRoutes.order, arguments: order);
        break;
      case Notification.paymentOrder:
        final order = OrderModel(id: orderId, orderType: orderType);
        Go.offAllNamed(NamedRoutes.home, arguments: {"homeIndex": 1});
        Go.toNamed(NamedRoutes.order, arguments: order);
        break;
      case Notification.notifyFromDashboard:
        Go.toNamed(NamedRoutes.notifications);
        break;
      default:
    }
  }

  static void navigateOnNotificationWidgetTap(Map<String, dynamic> data) {
    log("Notification WIDGET Data: $data");
    final type = Notification.getById(data['type']);
    final orderId = data['orderId'] ?? 0;
    final orderType = OrderType.getType(data['orderType'] ?? 0);
    switch (type) {
      case Notification.addNewOrder:
      case Notification.paymentOrder:
        Go.toNamed(NamedRoutes.order, arguments: OrderModel(id: orderId, orderType: orderType));
        break;
      default:
    }
  }
}
