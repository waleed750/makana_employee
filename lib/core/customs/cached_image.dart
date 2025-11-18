// ignore_for_file: depend_on_referenced_packages

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

import '../res/color_manager.dart';
import '../res/values_manager.dart';

class CachedImage extends StatelessWidget {
  final String url;
  final BoxFit? fit;
  final double? height, width, borderWidth;
  final BorderRadius? borderRadius;
  final ColorFilter? colorFilter;
  final Alignment? alignment;
  final Widget? child;
  final Widget? placeHolder;
  final Color borderColor;
  final Color? bgColor;
  final BoxShape boxShape;
  final bool haveBorderRadius;

  const CachedImage({
    super.key,
    required this.url,
    this.fit,
    this.width,
    this.height,
    this.placeHolder,
    this.borderRadius,
    this.colorFilter,
    this.alignment,
    this.child,
    this.boxShape = BoxShape.rectangle,
    this.borderColor = Colors.transparent,
    this.borderWidth,
    this.bgColor,
    this.haveBorderRadius = true,
  });

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: url,
      width: width,
      height: height,
      imageBuilder: (context, imageProvider) => Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: imageProvider,
            fit: fit ?? BoxFit.fill,
            colorFilter: colorFilter,
          ),
          borderRadius: haveBorderRadius ? borderRadius ?? BorderRadius.circular(AppSize.sH0) : null,
          shape: boxShape,
          border: Border.all(
            color: borderColor,
            width: borderWidth ?? 1,
          ),
        ),
        alignment: alignment ?? Alignment.center,
        child: child,
      ),
      placeholder: (context, url) => Container(
        width: width,
        height: height,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: haveBorderRadius ? borderRadius ?? BorderRadius.circular(0) : null,
          border: Border.all(color: borderColor, width: 1),
          shape: boxShape,
          color: bgColor ?? ColorManager.primary.withOpacity(.5),
        ),
        child: SpinKitFadingCircle(
          color: ColorManager.primary,
          size: AppSize.sH30,
        ),
      ),
      errorWidget: (context, url, error) => Container(
        width: width,
        height: height,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: bgColor ?? ColorManager.primary.withOpacity(.5),
          borderRadius: haveBorderRadius ? borderRadius ?? BorderRadius.circular(AppSize.sH0) : null,
          border: Border.all(color: borderColor, width: 1),
          shape: boxShape,
        ),
        child: Stack(
          children: [
            placeHolder ?? child ?? Container(),
            child ?? Container(),
          ],
        ),
      ),
    );
  }
}
