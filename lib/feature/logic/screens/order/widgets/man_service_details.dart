import 'package:flutter/material.dart';
import 'package:makanah/core/extensions/inherited_context.dart';
import 'package:makanah/core/extensions/translate_ext.dart';
import 'package:makanah/core/res/values_manager.dart';
import 'package:makanah/feature/logic/screens/order/widgets/payment_info_section.dart';

import '../../../../../core/enums/order_status.dart';
import '../../../models/responses_models/order_model.dart';
import 'order_widgets_imports.dart';

class ServiceDetails extends StatelessWidget {
  const ServiceDetails(this.details, {super.key});

  final OrderDetailsModel details;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(AppPadding.pH16).copyWith(bottom: context.viewPadding.bottom + AppPadding.pH16),
      child: Column(
        children: [
          ...details.serviceInfo.map(
            (service) => Column(
              children: [
                BuildServiceInfoWidget(
                  headerTitle: 'service_info'.tr(),
                  info: [
                    {'title': "service_name".tr(), 'value': service.name},
                    if (service.time.isNotEmpty) {'title': "service_time".tr(), 'value': service.time},
                    if (service.employeeName.isNotEmpty) {'title': "service_date".tr(), 'value': service.date},
                    {'title': "price".tr(), 'value': "${service.price}"},
                    if (service.employeeName.isNotEmpty) {'title': "employee_name".tr(), 'value': service.employeeName},
                  ],
                ),
                SizedBox(height: AppSize.sH10),
              ],
            ),
          ),
          if (details.reververationinfoDto != null) ...[
            BuildServiceInfoWidget(
              headerTitle: "booking_details".tr(),
              info: [
                {'title': "employee_name".tr(), 'value': details.reververationinfoDto!.employeeName},
                {'title': "service_date".tr(), 'value': details.reververationinfoDto!.date},
                {'title': "service_time".tr(), 'value': details.reververationinfoDto!.time},
              ],
            ),
          ],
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
