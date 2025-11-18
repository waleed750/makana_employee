import 'package:flutter/material.dart';
import 'package:makanah/core/extensions/inherited_context.dart';
import 'package:makanah/core/extensions/translate_ext.dart';
import 'package:makanah/feature/logic/screens/order/widgets/payment_info_section.dart';

import '../../../../../core/enums/order_status.dart';
import '../../../../../core/res/values_manager.dart';
import '../../../models/responses_models/order_model.dart';
import 'order_widgets_imports.dart';

class WomanOfferDetails extends StatelessWidget {
  const WomanOfferDetails(this.details, {super.key});

  final OrderDetailsModel details;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(AppPadding.pH16).copyWith(bottom: context.viewPadding.bottom + AppPadding.pH16),
      child: Column(
        children: [
          ...details.serviceOffer.map((e) => e.services).map(
            (services) {
              return Column(
                children: [
                  for (var service in services) ...[
                    Column(
                      children: [
                        BuildServiceInfoWidget(
                          headerTitle: 'offer_info'.tr(),
                          info: [
                            {'title': "service_name".tr(), 'value': service.name},
                            {'title': "service_time".tr(), 'value': service.time},
                            {'title': "price".tr(), 'value': service.price.toString()},
                            {'title': "employee_name".tr(), 'value': service.employeeName},
                          ],
                        ),
                        SizedBox(height: AppSize.sH10),
                      ],
                    )
                  ],
                ],
              );
            },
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
