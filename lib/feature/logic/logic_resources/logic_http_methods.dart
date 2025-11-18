// ignore_for_file: use_build_context_synchronously, file_names

part of 'logic_repo_imports.dart';

class LogicHttpMethods {
  final BuildContext context;

  FirebaseMessaging messaging = FirebaseMessaging.instance;

  LogicHttpMethods(this.context);

  Future<Map<String, dynamic>?> getNotification(int pageNumber, {required int pageSize}) async {
    dynamic result = await GenericHttp<NotificationBodyModel>(context).callApi(
      name: ApiNames.notifications,
      query: {
        "pageNumber": pageNumber,
        "pageSize": pageSize,
        "lang": context.lang,
      },
      returnType: ReturnType.Type,
      refresh: true,
      methodType: MethodType.Get,
      returnDataFun: (data) => data == null ? null : HandleData.instance.handleGetData(data, context),
    );

    return result;
  }

  Future<String?> deleteNotification(int id) async {
    dynamic result = await GenericHttp<dynamic>(context).callApi(
      name: ApiNames.deleteNotification,
      query: {"id": id},
      returnType: ReturnType.Type,
      refresh: true,
      methodType: MethodType.Post,
      returnDataFun: (data) => data == null ? null : HandleData.instance.handlePostData(data, context)?['message'],
    );
    return result;
  }

  Future<Map<String, dynamic>?> getOrderByStatus(OrderStatus status, {required int pageNumber, int pageSize = 10}) async {
    dynamic result = await GenericHttp<OrderModel>(context).callApi(
      name: ApiNames.orders,
      jsonBody: {
        "status": status.id,
        "lang": context.lang,
        "pageNumber": pageNumber,
        "pageSize": pageSize,
      },
      returnType: ReturnType.Type,
      refresh: true,
      methodType: MethodType.Post,
      returnDataFun: (data) => data == null ? null : HandleData.instance.handleGetData(data, context),
    );
    return result;
  }

  Future<OrderDetailsModel?> getOrderDetails(OrderModel order) async {
    final result = await GenericHttp<OrderDetailsModel?>(context).callApi(
      name: ApiNames.orderDetails,
      query: {
        "orderId": order.id,
        "orderType": order.orderType.id,
        "lang": context.lang,
      },
      returnType: ReturnType.Model,
      refresh: true,
      methodType: MethodType.Post,
      returnDataFun: (data) => HandleData.instance.handlePostData(data, context, fullData: false),
      toJsonFunc: (json) => json == null ? null : OrderDetailsModel.fromJson(json),
    );
    return result;
  }

  Future<bool> acceptOrder(int orderId) async {
    final result = await GenericHttp<dynamic>(context).callApi(
      name: ApiNames.acceptOrder,
      query: {"orderId": orderId, "lang": context.lang},
      returnType: ReturnType.Type,
      refresh: true,
      methodType: MethodType.Post,
      returnDataFun: (data) => HandleData.instance.handlePostData(data, context)?['key'],
    );
    return result == 'success';
  }

  Future<String?> finishOrder(int orderId) async {
    final result = await GenericHttp<dynamic>(context).callApi(
      name: ApiNames.finishOrder,
      query: {"orderId": orderId, "lang": context.lang},
      returnType: ReturnType.Type,
      refresh: true,
      methodType: MethodType.Post,
      returnDataFun: (data) => HandleData.instance.handlePostData(data, context),
    );
    return result?['message'];
  }

  Future<InvoiceDetailsModel?> getOrderInvoiceDetails(int orderId) async {
    final result = await GenericHttp<dynamic>(context).callApi(
      name: ApiNames.orderInvoice,
      query: {"orderId": orderId, "lang": context.lang},
      returnType: ReturnType.Model,
      refresh: true,
      methodType: MethodType.Get,
      toJsonFunc: (json) => json == null ? null : InvoiceDetailsModel.fromJson(json),
      returnDataFun: (data) => data?['data'],
    );
    return result;
  }

  Future<String?> cancelOrder(String cancelReason, int orderId) async {
    Map<String, dynamic> query = {"orderId": orderId, "textCancel": cancelReason};
    dynamic result = await GenericHttp<dynamic>(context).callApi(
      name: ApiNames.cancelOrder,
      query: query,
      returnType: ReturnType.Type,
      methodType: MethodType.Post,
      toJsonFunc: (data) => HandleData.instance.handlePostData(data, context),
    );
    return result?['message'];
  }
}
