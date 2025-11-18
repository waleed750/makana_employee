import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:makanah/core/extensions/translate_ext.dart';

import '../../core/navigator/navigator.dart';
import '../../core/res/color_manager.dart';
import '../core/navigator/named_routes.dart';
import '../core/res/font_manager.dart';
import '../core/res/text_style_manager.dart';

class BuildVisitorDialog extends StatelessWidget {
  final String? subTitle;
  const BuildVisitorDialog({super.key, this.subTitle});

  @override
  Widget build(BuildContext context) {
    // check platform if ios show CupertinoAlertDialog else show  AlertDialog
    if (Platform.isIOS) {
      return CupertinoAlertDialog(
        title: Text(
          "uRVisitor".tr(),
          style: TextStyleManager.titlesStyle.copyWith(
            color: ColorManager.primary,
            fontSize: FontSize.s12,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Text(
          subTitle ?? "visitorText".tr(),
          style: TextStyleManager.titlesStyle.copyWith(
            color: ColorManager.blackOpacity,
            fontSize: FontSize.s10,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Go.back(),
            child: Text(
              "cancel".tr(),
              style: TextStyleManager.titlesStyle.copyWith(
                color: ColorManager.blackOpacity,
                fontSize: FontSize.s12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          TextButton(
            onPressed: () => Go.offAllNamed(NamedRoutes.login),
            child: Text(
              "login".tr(),
              style: TextStyleManager.titlesStyle.copyWith(
                color: ColorManager.primary,
                fontSize: FontSize.s12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      );
    } else {
      return AlertDialog(
        title: Text(
          "uRVisitor".tr(),
          style: TextStyleManager.titlesStyle.copyWith(
            color: ColorManager.primary,
            fontSize: FontSize.s12,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Text(
          subTitle ?? "visitorText".tr(),
          style: TextStyleManager.titlesStyle.copyWith(
            color: ColorManager.blackOpacity,
            fontSize: FontSize.s10,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Go.back(),
            child: Text(
              "cancel".tr(),
              style: TextStyleManager.titlesStyle.copyWith(
                color: ColorManager.blackOpacity,
                fontSize: FontSize.s12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          TextButton(
            onPressed: () => Go.offAllNamed(NamedRoutes.login),
            child: Text(
              "login".tr(),
              style: TextStyleManager.titlesStyle.copyWith(
                color: ColorManager.primary,
                fontSize: FontSize.s12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      );
    }
  }
}
