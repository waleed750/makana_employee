part of 'order_widgets_imports.dart';

class BuildRejectBottomSheet extends StatelessWidget {
  const BuildRejectBottomSheet(this.orderId, {super.key});

  final int orderId;

  @override
  Widget build(BuildContext context) {
    return DataProvider(
      create: () => OrderData(),
      child: Builder(
        builder: (context) {
          final orderData = context.readData<OrderData>();
          return Padding(
            padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
            child: Form(
              key: orderData.cancelFormKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: EdgeInsets.all(AppPadding.pW16).copyWith(top: AppSize.sH30),
                    child: Column(
                      children: [
                        Text(
                          "rejection_reason".tr(),
                          style: TextStyleManager.titleBoldStyle.copyWith(
                            fontSize: FontSize.s18,
                          ),
                        ),
                        SizedBox(height: AppSize.sH20),
                        CustomTextField(
                          fieldTypes: FieldTypes.normal,
                          controller: orderData.cancelController,
                          type: TextInputType.multiline,
                          hint: "rejection_reason".tr(),
                          minLines: 7,
                          action: TextInputAction.done,
                          validate: (value) => value!.validateEmpty(context),
                        ),
                      ],
                    ),
                  ),
                  BottomNavBarAlternative(
                    color: ColorManager.darkScaffoldBg,
                    padding: EdgeInsets.all(AppPadding.pW16),
                    child: SpacedRowExt.withSpacing(
                      spacing: AppSize.sW15,
                      children: [
                        Expanded(
                          child: LoadingButton(
                            btnKey: orderData.sendKey,
                            title: "send".tr(),
                            margin: EdgeInsets.zero,
                            borderColor: ColorManager.secondary,
                            height: 56.h,
                            backgroundColor: ColorManager.white,
                            textColor: ColorManager.black,
                            onTap: () async => await orderData.sendRejectionReason(context, orderId: orderId),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
