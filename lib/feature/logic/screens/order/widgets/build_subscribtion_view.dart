part of 'order_widgets_imports.dart';

class BuildSubscriptionView extends StatelessWidget {
  const BuildSubscriptionView(this.details, {super.key});

  final OrderDetailsModel details;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(AppPadding.pH16).copyWith(bottom: context.viewPadding.bottom + AppPadding.pH16),
      child: Column(
        children: [
          BuildServiceInfoWidget(
            headerTitle: "visit_info".tr(),
            backgroundColor: ColorManager.secondary,
            dividerColor: ColorManager.dividerGrey,
            borderColor: ColorManager.black,
            textColor: ColorManager.white,
            mainAxisSpacing: AppSize.sH16,
            borderRadius: BorderRadius.circular(AppSize.sH6),
            info: [
              {'title': "package_name".tr(), 'value': details.packageInfo!.packageName},
              {'title': "visit_time".tr(), 'value': details.packageInfo!.visitTime},
              {'title': "price".tr(), 'value': details.packageInfo!.price.toString()},
              {'title': "visit_date".tr(), 'value': details.packageInfo!.visitDate},
            ],
            additionalGridItemInfo: [
              {
                'title': "package_services".tr(),
                'value': details.orderInfo.orderType == OrderType.packageMan
                    ? ' ${details.packageInfo!.service.first.name} _ ${details.packageInfo!.service.last.name} ( ${details.packageInfo!.employeeName} )'
                    : details.packageInfo!.service.map((e) => "${e.name} ( ${e.employeeName} )").toList(),
              }
            ],
          ),
          SizedBox(height: AppSize.sH20),
          BuildTotalPriceWidget(
            info: [
              {
                'title': "package_price".tr(),
                'value': "${details.packageInfo!.price}",
                'style': TextStyleManager.titlesStyle.copyWith(
                  color: const Color(0xFF919191),
                  fontSize: FontSize.s14,
                  height: 24 / 14,
                ),
                'value_style': TextStyleManager.titlesStyle.copyWith(
                  color: ColorManager.black,
                  fontSize: FontSize.s14,
                  height: 24 / 14,
                ),
              },
              {
                'title': "vat".tr(),
                'value': "${details.paymentInfoDto.vatPrice}",
                'style': TextStyleManager.titlesStyle.copyWith(
                  color: const Color(0xFF919191),
                  fontSize: FontSize.s14,
                  height: 24 / 14,
                ),
                'value_style': TextStyleManager.titlesStyle.copyWith(
                  color: ColorManager.black,
                  fontSize: FontSize.s14,
                  height: 24 / 14,
                ),
              },
              {
                'title': "total_price".tr(),
                'value': "${details.paymentInfoDto.totalPrice}",
                'style': TextStyleManager.titleBoldStyle.copyWith(
                  color: ColorManager.secondary,
                  fontSize: FontSize.s14,
                  height: 24 / 14,
                ),
              },
            ],
          ),
        ],
      ),
    );
  }
}
