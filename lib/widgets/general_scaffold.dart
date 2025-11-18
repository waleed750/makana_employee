import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../core/res/color_manager.dart';
import '../core/res/font_manager.dart';
import '../core/res/text_style_manager.dart';

class GeneralScaffold extends StatelessWidget {
  final dynamic title;
  final Widget body;
  final bool back;
  final double elevation;
  final List<Widget>? actions;
  final VoidCallback? onLeadingPressed;
  final Widget? bottomNavigationBar;
  final Widget? leading;
  final bool centerTitle;
  final Color? scaffoldBackgroundColor;
  final Object? tag;

  const GeneralScaffold({
    super.key,
    this.back = true,
    this.elevation = 0,
    required this.title,
    required this.body,
    this.actions,
    this.onLeadingPressed,
    this.bottomNavigationBar,
    this.centerTitle = true,
    this.scaffoldBackgroundColor,
    this.tag,
    this.leading,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: scaffoldBackgroundColor ?? ColorManager.authBg,
      bottomNavigationBar: bottomNavigationBar,
      resizeToAvoidBottomInset: true,
      extendBody: true,
      appBar: AppBar(
        elevation: elevation,
        automaticallyImplyLeading: false,
        systemOverlayStyle: const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.light,
          statusBarBrightness: Brightness.dark,
        ),
        centerTitle: centerTitle,
        leadingWidth: back == false && centerTitle == false ? 20 : 90,
        backgroundColor: ColorManager.primary,
        toolbarHeight: 100.h - MediaQuery.of(context).viewPadding.top,
        title: title.runtimeType == String
            ? Text(
                title,
                style: TextStyleManager.dropdownItemStyle.copyWith(
                  fontSize: FontSize.s16,
                  color: ColorManager.white,
                  fontWeight: FontWeight.bold,
                ),
              )
            : title,
        actions: actions ?? [],
        leading: back
            ? IconButton(
                icon: const Icon(Icons.arrow_back),
                iconSize: 25,
                color: ColorManager.white,
                onPressed: onLeadingPressed ?? () => Navigator.pop(context),
              )
            : leading ?? const SizedBox(),
      ),
      body: body,
    );
  }
}
