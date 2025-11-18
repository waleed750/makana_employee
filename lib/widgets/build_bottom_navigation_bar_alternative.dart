import 'package:flutter/material.dart';
import 'package:makanah/core/res/values_manager.dart';

class BottomNavBarAlternative extends StatelessWidget {
  const BottomNavBarAlternative({
    super.key,
    this.padding,
    this.color,
    this.child,
  });

  final EdgeInsets? padding;
  final Color? color;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.of(context).viewPadding.bottom;
    return Container(
      width: double.infinity,
      padding: padding?.copyWith(bottom: bottom == 0 ? AppPadding.pH16 : bottom),
      color: color,
      child: child,
    );
  }
}
