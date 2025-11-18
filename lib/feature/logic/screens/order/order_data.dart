part of 'order_imports.dart';

class OrderData {
  GlobalKey<CustomButtonState> acceptKey = GlobalKey<CustomButtonState>();
  GlobalKey<CustomButtonState> finishKey = GlobalKey<CustomButtonState>();
  GlobalKey<CustomButtonState> invoiceKey = GlobalKey<CustomButtonState>();
  GlobalKey<CustomButtonState> sendKey = GlobalKey<CustomButtonState>();

  final cancelController = TextEditingController();
  final cancelFormKey = GlobalKey<FormState>();

  GenericBloc<DownloadProgress?> downloadProgress = GenericBloc<DownloadProgress?>(null);

  GenericBloc<OrderDetailsModel?> orderDetails = GenericBloc<OrderDetailsModel?>(null);

  Future<void> getOrderDetails(BuildContext context, OrderModel orderModel) async {
    final details = await LogicRepository(context).getOrderDetails(orderModel);
    if (details != null) orderDetails.onUpdateData(details);
  }

  Future<void> acceptOrder(BuildContext context, int orderId) async {
    acceptKey.currentState!.animateForward();
    final isAccepted = await LogicRepository(context).acceptOrder(orderId);
    if (isAccepted) {
      acceptKey.currentState!.animateReverse();
      if (!context.mounted) return;
      showModalBottomSheet(
        context: context,
        isDismissible: false,
        enableDrag: false,
        builder: (context) => const BuildSuccessBottomSheet(orderStatus: OrderStatus.current),
      );
    }
  }

  Future<void> rejectOrder(BuildContext context, int orderId) async {
    final result = await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => BuildRejectBottomSheet(orderId),
    );

    if (result != null) {
      if (!context.mounted) return;
      showModalBottomSheet(
        context: context,
        isDismissible: false,
        enableDrag: false,
        builder: (context) => BuildSuccessBottomSheet(message: result, orderStatus: OrderStatus.canceled),
      );
    }
  }

  Future<void> sendRejectionReason(BuildContext context, {required int orderId}) async {
    if (!cancelFormKey.currentState!.validate()) return;
    sendKey.currentState!.animateForward();
    final cancelMessage = await LogicRepository(context).cancelOrder(
      cancelReason: cancelController.text,
      orderId: orderId,
    );
    sendKey.currentState!.animateReverse();
    if (cancelMessage != null) {
      Go.back(cancelMessage);
    }
  }

  Future<void> finishOrder(BuildContext context, int orderId) async {
    finishKey.currentState!.animateForward();
    final finishMessage = await LogicRepository(context).finishOrder(orderId);
    finishKey.currentState!.animateReverse();
    if (finishMessage != null && finishMessage.isNotEmpty) {
      showSnackBar(finishMessage);
      Go.back(OrderStatus.finished);
    }
  }

  void getOrderInvoiceDetails(BuildContext context, int orderId) async {
    invoiceKey.currentState!.animateForward();
    final response = await LogicRepository(context).getOrderInvoiceDetails(orderId);
    invoiceKey.currentState!.animateReverse();
    if (response != null) {
      Go.toNamed(NamedRoutes.orderInvoice, arguments: response);
    }
  }
}
