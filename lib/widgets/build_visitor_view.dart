import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:makanah/core/extensions/translate_ext.dart';

import '../../core/navigator/named_routes.dart';
import '../../core/navigator/navigator.dart';
import '../../core/res/color_manager.dart';
import '../../core/res/font_manager.dart';
import '../../core/res/text_style_manager.dart';
import '../../core/res/values_manager.dart';
import '../core/customs/custom_elevated_button.dart';

class BuildVisitorView extends StatelessWidget {
  final String? title;
  const BuildVisitorView({super.key, this.title});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          CupertinoIcons.person_alt_circle_fill,
          size: 100.sp,
          color: ColorManager.primary,
        ),
        SizedBox(height: AppPadding.pH20),
        Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                title ?? "urVisitorLoginAgain".tr(),
                style: TextStyleManager.titlesStyle.copyWith(
                  fontSize: FontSize.s12,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: AppPadding.pH20),
              CustomElevatedButton(
                title: "loginn".tr(),
                onPressed: () => Go.offAllNamed(NamedRoutes.login),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
