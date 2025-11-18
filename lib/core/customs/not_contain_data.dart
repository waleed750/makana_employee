import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import '../res/assets_manager.dart';
import '../res/color_manager.dart';
import '../res/font_manager.dart';
import '../res/values_manager.dart';

class EmptyDataWidget extends StatelessWidget {
  const EmptyDataWidget({super.key, this.title, this.description});

  final String? title;
  final String? description;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppPadding.pW16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Lottie.asset(AssetsManager.empty_cart, height: 300, width: 300),
          SizedBox(height: AppSize.sH10),
          if (title != null) ...[
            Text(
              title!,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: FontSize.s16,
                color: ColorManager.secondry,
              ),
            ),
          ],
          SizedBox(height: AppSize.sH10),
          if (description != null) ...[
            Text(
              description!,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: FontSize.s14,
                color: ColorManager.secondry,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
