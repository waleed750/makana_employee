// ignore_for_file: overridden_fields

import 'package:flutter/material.dart';
import 'package:makanah/core/res/text_style_manager.dart';

import '../res/values_manager.dart';

class CustomElevatedButton extends ElevatedButton {
  CustomElevatedButton({
    super.key,
    required this.onPressed,
    this.borderRadius,
    this.backgroundColor,
    this.fixedSize,
    this.minimumSize,
    this.maximumSize,
    this.fontSize,
    this.fontfamily,
    this.elevation,
    this.fontWeight,
    this.padding,
    this.textColor,
    this.borderColor,
    required this.title,
  }) : super(
          onPressed: onPressed,
          child: Text(title),
          style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: borderRadius ?? BorderRadius.circular(AppSize.sH8),
              side: borderColor != null ? BorderSide(color: borderColor) : BorderSide.none,
            ),
            backgroundColor: backgroundColor,
            disabledBackgroundColor: backgroundColor,
            foregroundColor: textColor,
            disabledForegroundColor: textColor,
            elevation: elevation,
            textStyle: TextStyleManager.customElevatedButtonStyle.copyWith(
              color: textColor,
              fontSize: fontSize,
              fontFamily: fontfamily,
              fontWeight: fontWeight,
            ),
            padding: padding,
            fixedSize: fixedSize,
            maximumSize: maximumSize,
            minimumSize: minimumSize,
          ),
        );

  @override
  final VoidCallback? onPressed;
  final String title;
  final String? fontfamily;
  final double? elevation;
  final BorderRadiusGeometry? borderRadius;
  final EdgeInsetsGeometry? padding;
  final Color? backgroundColor, textColor, borderColor;
  final double? fontSize;
  final FontWeight? fontWeight;
  final Size? fixedSize, minimumSize, maximumSize;
}
