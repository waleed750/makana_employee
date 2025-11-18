// ignore_for_file: depend_on_referenced_packages

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

import '../res/color_manager.dart';
import '../res/font_manager.dart';
import '../res/text_style_manager.dart';
import '../res/values_manager.dart';
import 'custom_button_animated.dart';

class LoadingButton extends StatelessWidget {
  final GlobalKey<CustomButtonState> btnKey;
  final String title;
  final VoidCallback onTap;
  final Color? textColor;
  final bool roundLoadingShape;
  final Color? backgroundColor;
  final Color? borderColor;
  final double? borderRadius;
  final EdgeInsets? margin;
  final double? width;
  final double? height;
  final double? fontSize;
  final String? fontFamily;
  final FontWeight? fontWeight;
  final Color? loaderColor;

  const LoadingButton({
    super.key,
    required this.title,
    required this.onTap,
    this.backgroundColor,
    this.textColor,
    this.borderRadius,
    this.margin,
    this.borderColor,
    this.fontFamily,
    this.fontSize,
    this.width,
    this.height,
    this.roundLoadingShape = false,
    this.fontWeight,
    this.loaderColor,
    required this.btnKey,
  });

  @override
  Widget build(BuildContext context) {
    Color border = backgroundColor ?? ColorManager.primary;
    return Container(
      margin: margin ??
          EdgeInsets.symmetric(
            horizontal: AppMargin.mW10,
            vertical: AppMargin.mH10,
          ),
      child: CustomButtonAnimation(
        key: btnKey,
        onTap: onTap,
        roundLoadingShape: roundLoadingShape,
        width: width ?? 1.sw,
        minWidth: AppSize.sW50,
        height: height ?? AppSize.sH56,
        color: backgroundColor ?? ColorManager.primary,
        borderRadius: borderRadius ?? AppSize.sH10,
        borderSide: BorderSide(color: borderColor ?? border, width: 1),
        loader: Container(
          padding: EdgeInsets.all(AppPadding.pH10),
          child: SpinKitFadingCube(
            color: loaderColor ?? ColorManager.secondary,
            size: AppSize.sH20,
          ),
        ),
        child: Text(
          title,
          style: TextStyleManager.loadingButtonStyle.copyWith(
            fontSize: fontSize ?? FontSize.s14,
            color: textColor ?? ColorManager.black,
          ),
        ),
      ),
    );
  }
}
