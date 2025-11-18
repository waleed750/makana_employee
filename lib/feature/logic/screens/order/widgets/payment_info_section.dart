import 'package:flutter/material.dart';
import 'package:makanah/core/extensions/translate_ext.dart';

import '../../../models/responses_models/order_model.dart';
import 'order_widgets_imports.dart';

class PaymentInfoSection extends StatelessWidget {
  const PaymentInfoSection(this.paymentInfoDto, {super.key});

  final PaymentInfoDto paymentInfoDto;

  @override
  Widget build(BuildContext context) {
    return BuildServiceInfoWidget(
      headerTitle: "payment_informations".tr(),
      info: [
        {'title': "services_price".tr(), 'value': paymentInfoDto.servicePrice.toString()},
        {'title': "vat".tr(), 'value': '${paymentInfoDto.vatPrice.toString()} ${"currency".tr()}'},
        {'title': "total_price".tr(), 'value': paymentInfoDto.totalPrice.toString()},
        {'title': "discount_value".tr(), 'value': '${paymentInfoDto.dicountPrice.toString()} ${"currency".tr()}'},
      ],
    );
  }
}
