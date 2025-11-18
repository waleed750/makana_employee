part of 'order_widgets_imports.dart';

class BuildSuccessBottomSheet extends StatelessWidget {
  const BuildSuccessBottomSheet({super.key, this.message, this.orderStatus});

  final String? message;
  final OrderStatus? orderStatus;

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async => false,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: EdgeInsets.all(AppSize.sW25),
            child: Column(
              children: [
                Image.asset(AssetsManager.check, width: 70.w, height: 70.w),
                SizedBox(height: AppSize.sH13),
                Text(
                  message ?? 'reservation_accept_message'.tr(),
                  textAlign: TextAlign.center,
                  style: TextStyleManager.titleBoldStyle.copyWith(height: 1.1),
                ),
              ],
            ),
          ),
          SizedBox(height: AppSize.sH15),
          BottomNavBarAlternative(
            color: ColorManager.darkScaffoldBg,
            padding: EdgeInsets.all(AppPadding.pW16),
            child: SpacedRowExt.withSpacing(
              spacing: AppSize.sW15,
              children: [
                Expanded(
                  child: CustomElevatedButton(
                    title: 'go_reservations'.tr(),
                    padding: EdgeInsets.zero,
                    borderColor: ColorManager.secondary,
                    backgroundColor: ColorManager.white,
                    onPressed: () => Go.offAllNamed(NamedRoutes.home, arguments: {
                      "homeIndex": 1,
                      "orderStatus": orderStatus,
                    }),
                  ),
                ),
                Expanded(
                  child: CustomElevatedButton(
                    title: 'back_home'.tr(),
                    padding: EdgeInsets.zero,
                    textColor: ColorManager.lightGrey5,
                    backgroundColor: ColorManager.white,
                    onPressed: () => Go.offAllNamed(NamedRoutes.home, arguments: {"homeIndex": 0}),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
