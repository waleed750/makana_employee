part of 'order_widgets_imports.dart';

class BuildBottomWidget extends StatelessWidget {
  const BuildBottomWidget({required this.orderId, required this.orderStatus, super.key});

  final int orderId;
  final OrderStatus orderStatus;

  @override
  Widget build(BuildContext context) {
    final orderData = context.readData<OrderData>();
    final bottomPadding = MediaQuery.of(context).viewPadding.bottom > 0 ? MediaQuery.of(context).viewPadding.bottom : AppPadding.pH16;
    switch (orderStatus) {
      case OrderStatus.newOrder:
        if (context.user.salonType == SalonType.men) {
          return Container(
            width: double.infinity,
            padding: EdgeInsets.all(AppPadding.pH16).copyWith(bottom: bottomPadding),
            color: ColorManager.darkScaffoldBg,
            child: SpacedRowExt.withSpacing(
              spacing: AppSize.sW15,
              children: [
                Expanded(
                  child: LoadingButton(
                    btnKey: orderData.acceptKey,
                    title: 'accept'.tr(),
                    margin: EdgeInsets.zero,
                    onTap: () => orderData.acceptOrder(context, orderId),
                    backgroundColor: ColorManager.white,
                    height: 56.h,
                    textColor: ColorManager.black,
                    borderColor: ColorManager.secondary,
                  ),
                ),
                Expanded(
                  child: CustomElevatedButton(
                    title: "reject".tr(),
                    backgroundColor: ColorManager.red,
                    textColor: ColorManager.white,
                    onPressed: () async => await orderData.rejectOrder(context, orderId),
                  ),
                ),
              ],
            ),
          );
        } else {
          return const Offstage();
        }
      case OrderStatus.current:
        return Container(
          width: double.infinity,
          padding: EdgeInsets.all(AppPadding.pH16).copyWith(bottom: bottomPadding),
          color: ColorManager.darkScaffoldBg,
          child: LoadingButton(
            btnKey: orderData.finishKey,
            title: "finish_order".tr(),
            borderColor: ColorManager.secondary,
            backgroundColor: ColorManager.white,
            onTap: () => orderData.finishOrder(context, orderId),
          ),
        );
      case OrderStatus.finished:
        return Container(
          width: double.infinity,
          padding: EdgeInsets.all(AppPadding.pH16).copyWith(bottom: bottomPadding),
          color: ColorManager.darkScaffoldBg,
          child: LoadingButton(
            btnKey: orderData.invoiceKey,
            title: 'invoice'.tr(),
            borderColor: ColorManager.secondary,
            backgroundColor: ColorManager.white,
            onTap: () => orderData.getOrderInvoiceDetails(context, orderId),
          ),
        );
      default:
        return const Offstage();
    }
  }
}
