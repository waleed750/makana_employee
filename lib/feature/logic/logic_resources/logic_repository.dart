// ignore_for_file: file_names

part of 'logic_repo_imports.dart';

class LogicRepository {
  late LogicHttpMethods _logicHttpMethods;

  LogicRepository(BuildContext context) {
    _logicHttpMethods = LogicHttpMethods(context);
  }

  Future<Map<String, dynamic>?> getNotification(int pageNumber, {required int pageSize}) async =>
      await _logicHttpMethods.getNotification(pageNumber, pageSize: pageSize);

  Future<String?> deleteNotification(int id) async => await _logicHttpMethods.deleteNotification(id);

  Future<Map<String, dynamic>?> getOrderByStatus(OrderStatus status, {required int pageNumber, required int pageSize}) async =>
      await _logicHttpMethods.getOrderByStatus(status, pageNumber: pageNumber, pageSize: pageSize);

  Future<OrderDetailsModel?> getOrderDetails(OrderModel order) async => await _logicHttpMethods.getOrderDetails(order);

  Future<bool> acceptOrder(int orderId) async => await _logicHttpMethods.acceptOrder(orderId);

  Future<String?> finishOrder(int orderId) async => await _logicHttpMethods.finishOrder(orderId);

  Future<InvoiceDetailsModel?> getOrderInvoiceDetails(int orderId) async => await _logicHttpMethods.getOrderInvoiceDetails(orderId);

  Future<String?> cancelOrder({required String cancelReason, required int orderId}) async => await _logicHttpMethods.cancelOrder(cancelReason, orderId);
}
