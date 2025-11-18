import 'package:flutter/material.dart';
import 'package:makanah/core/extensions/inherited_context.dart';
import 'package:makanah/core/extensions/translate_ext.dart';
import 'package:makanah/feature/logic/models/responses_models/order_model.dart';
import 'package:makanah/feature/logic/screens/order/widgets/payment_info_section.dart';

import '../../../../../core/enums/order_status.dart';
import '../../../../../core/res/color_manager.dart';
import '../../../../../core/res/text_style_manager.dart';
import '../../../../../core/res/values_manager.dart';
import 'order_widgets_imports.dart';

class ManOfferDetails extends StatelessWidget {
  const ManOfferDetails(this.details, {super.key});

  final OrderDetailsModel details;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(AppPadding.pH16).copyWith(bottom: context.viewPadding.bottom + AppPadding.pH16),
      child: Column(
        children: [
          ...details.serviceOffer.map(
            (offer) => Column(
              children: [
                BuildServiceInfoWidget(
                  headerTitle: 'offer_info'.tr(),
                  info: [
                    {'title': "offer_name".tr(), 'value': offer.name},
                    {'title': "price".tr(), 'value': "${offer.price}"},
                  ],
                  additionalGridItemInfo: [
                    {
                      'title': "offer_services".tr(),
                      'value': offer.services.map((e) => e.name).join(', ').toString(),
                      'value_style': TextStyleManager.primaryStyle.copyWith(
                        color: ColorManager.black,
                        height: 33 / 16,
                      ),
                    },
                  ],
                ),
                SizedBox(height: AppSize.sH10),
              ],
            ),
          ),
          BuildServiceInfoWidget(
            headerTitle: "booking_details".tr(),
            info: [
              {'title': "employee_name".tr(), 'value': details.reververationinfoDto!.employeeName},
              {'title': "service_date".tr(), 'value': details.reververationinfoDto!.date},
              {'title': "service_time".tr(), 'value': details.reververationinfoDto!.time},
            ],
          ),
          SizedBox(height: AppSize.sH10),
          PaymentInfoSection(details.paymentInfoDto),
          if (details.orderInfo.status == OrderStatus.canceled) ...[
            SizedBox(height: AppSize.sH10),
            BuildServiceInfoWidget(
              headerTitle: "cancel_reason".tr(),
              message: details.orderInfo.cancelText,
            ),
          ],
        ],
      ),
    );
  }
}
