import 'package:flutter/material.dart';
import 'package:makanah/core/res/values_manager.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerWidget extends StatelessWidget {
  const ShimmerWidget.horizontal({
    super.key,
    double? height,
    double? width = double.infinity,
    Widget? child,
    BorderRadiusGeometry? borderRadius,
  })  : _height = height,
        _width = width,
        _child = child,
        _isCircle = false,
        _borderRadius = borderRadius;

  const ShimmerWidget.vertical({
    super.key,
    double? width,
    double? height = double.infinity,
    BorderRadiusGeometry? borderRadius,
    Widget? child,
  })  : _width = width,
        _height = height,
        _child = child,
        _isCircle = false,
        _borderRadius = borderRadius;

  const ShimmerWidget.circular({
    super.key,
    double? radius,
    EdgeInsetsGeometry? padding,
    Widget? child,
  })  : _width = radius,
        _height = radius,
        _child = child,
        _isCircle = true,
        _borderRadius = null;

  final double? _height;
  final double? _width;
  final BorderRadiusGeometry? _borderRadius;
  final bool _isCircle;
  final Widget? _child;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: 0.6,
      child: Shimmer.fromColors(
        baseColor: Colors.grey[300]!,
        highlightColor: Colors.grey[200]!,
        enabled: true,
        direction: ShimmerDirection.ltr,
        period: const Duration(seconds: 2),
        child: Container(
          width: _width,
          height: _height,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: _borderRadius ?? (_height == _width ? null : BorderRadius.circular(AppSize.sH5)),
            shape: _isCircle ? BoxShape.circle : BoxShape.rectangle,
          ),
          child: _child,
        ),
      ),
    );
  }
}
