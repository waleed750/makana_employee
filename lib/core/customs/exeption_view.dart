import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';

import '../localization/localization_methods.dart';
import '../res/assets_manager.dart';
import '../res/color_manager.dart';
import '../res/font_manager.dart';
import '../res/values_manager.dart';

class NetworkExceptionView extends StatelessWidget {
  const NetworkExceptionView({super.key, required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Lottie.asset(
          AssetsManager.no_internet,
          width: MediaQuery.of(context).size.width * .7,
          height: MediaQuery.of(context).size.height * .3,
        ),
        Container(
          margin: EdgeInsets.symmetric(vertical: AppMargin.mH20),
          child: Center(
            child: Text(
              tr(context, "check_internet"),
              style: TextStyle(
                fontSize: FontSize.s14,
                fontWeight: FontWeight.w600,
                color: ColorManager.black,
              ),
            ),
          ),
        ),
        SizedBox(height: 15.h),
        FloatingActionButton(
          onPressed: onRetry,
          backgroundColor: ColorManager.primary,
          tooltip: tr(context, "try_again"),
          child: const Icon(Icons.replay_rounded),
        ),
      ],
    );
  }
}
