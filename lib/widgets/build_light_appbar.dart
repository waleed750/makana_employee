// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:makanah/core/extensions/inherited_context.dart';
import 'package:makanah/core/res/color_manager.dart';
import 'package:makanah/core/res/font_manager.dart';
import 'package:makanah/core/res/values_manager.dart';

class BuildLightAppBar extends StatelessWidget implements PreferredSizeWidget {
  const BuildLightAppBar({
    super.key,
    required this.title,
    this.titleSpacing = NavigationToolbar.kMiddleSpacing,
    this.centerTitle = false,
  });

  final String title;
  final double titleSpacing;
  final bool centerTitle;

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAliasWithSaveLayer,
      decoration: BoxDecoration(
        color: ColorManager.lightAppBarBG,
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(AppSize.sH15),
        ),
        boxShadow: [
          BoxShadow(
            color: ColorManager.black.withOpacity(0.2),
            offset: const Offset(0, 3),
            blurRadius: 6,
          ),
        ],
      ),
      child: AppBar(
        title: Text(title),
        titleSpacing: context.canPop ? 0.0 : titleSpacing,
        centerTitle: centerTitle,
        backgroundColor: ColorManager.lightAppBarBG,
        surfaceTintColor: Colors.transparent,
        systemOverlayStyle: const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarBrightness: Brightness.light,
          statusBarIconBrightness: Brightness.dark,
        ),
        iconTheme: IconThemeData(color: ColorManager.black),
        titleTextStyle: TextStyle(
          fontSize: AppSize.sW20,
          height: 26 / 20,
          fontFamily: FontManager.fontFamily,
          color: ColorManager.black,
          fontWeight: FontWeightManager.bold,
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
