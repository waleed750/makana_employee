part of 'order_imports.dart';

class OrderView extends StatelessWidget {
  const OrderView({super.key, required this.order});

  final OrderModel order;

  @override
  Widget build(BuildContext context) {
    return DataProvider(
      create: () => OrderData()..getOrderDetails(context, order),
      child: Builder(
        builder: (context) {
          final orderData = context.readData<OrderData>();
          return BlocBuilder<GenericBloc<OrderDetailsModel?>, GenericState<OrderDetailsModel?>>(
            bloc: orderData.orderDetails,
            builder: (context, state) {
              return Scaffold(
                appBar: BuildLightAppBar(title: "details".tr()),
                body: state.data == null ? CustomLoading.showLoadingView() : OrderDetailsSection(state.data!),
                bottomNavigationBar: state.data == null
                    ? null
                    : BuildBottomWidget(
                        orderId: order.id,
                        orderStatus: state.data!.orderInfo.status,
                      ),
              );
            },
          );
        },
      ),
    );
  }
}
