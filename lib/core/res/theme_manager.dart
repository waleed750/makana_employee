// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'color_manager.dart';
import 'font_manager.dart';
import 'style_manager.dart';
import 'text_style_manager.dart';
import 'values_manager.dart';

ThemeData getAppTheme() => ThemeData(
      // useMaterial3: true,
      // errorColor: ColorManager.error,
      // main Colors
      primaryColor: ColorManager.primary,
      primaryColorLight: ColorManager.lightprimary,
      fontFamily: "URW",
      primaryColorDark: ColorManager.darkprimary,
      scaffoldBackgroundColor: ColorManager.white,
      disabledColor: ColorManager.secondary,
      cardColor: ColorManager.card,
      // splashColor: ColorManager.lightprimary, //ripple effect color
      // card Theme
      cardTheme: CardThemeData(
        color: ColorManager.card,
        elevation: AppSize.sH4,
      ),
      bottomSheetTheme: BottomSheetThemeData(
        modalBackgroundColor: ColorManager.white,
        dragHandleSize: Size.fromHeight(5.h),
        dragHandleColor: const Color(0xFF010101).withOpacity(0.56),
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      ),

      //dialog theme
      dialogTheme: DialogThemeData(
        backgroundColor: ColorManager.white,
        elevation: AppSize.sH4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppSize.sH10)),
        titleTextStyle: regularFont(
          color: ColorManager.secondry,
          fontSized: FontSize.s14,
        ),
        contentTextStyle: regularFont(
          color: ColorManager.secondry,
          fontSized: FontSize.s12,
        ),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          foregroundColor: ColorManager.black,
          backgroundColor: ColorManager.buttonBG,
          elevation: 0,
          textStyle: TextStyleManager.customElevatedButtonStyle,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSize.sH8),
          ),
          maximumSize: Size(double.infinity, 56.h),
          minimumSize: Size.fromHeight(56.h),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: ColorManager.black,
          padding: EdgeInsets.zero,
          visualDensity: const VisualDensity(vertical: -4.0),
          textStyle: TextStyleManager.titlesStyle.copyWith(
            decoration: TextDecoration.none,
            fontSize: FontSize.s12,
          ),
        ),
      ),
      //  bottomNavigationBar  theme
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: ColorManager.white,
        elevation: AppSize.sH4,
        selectedItemColor: ColorManager.secondary,
        selectedLabelStyle: regularFont(
          color: ColorManager.white,
          fontSized: FontSize.s12,
        ),
      ),

      inputDecorationTheme: InputDecorationTheme(
        contentPadding: EdgeInsets.all(AppPadding.pH8),
        hintStyle: TextStyleManager.hintFieldStyle,
        labelStyle: TextStyleManager.labelFieldStyle,
        errorStyle: TextStyleManager.primaryStyle,
        fillColor: ColorManager.white,
        filled: true,
        // enable border Style
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSize.sH6),
          borderSide: BorderSide(color: Colors.transparent, width: AppSize.sH1),
        ),
        // focused border Style
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSize.sH6),
          borderSide: BorderSide(color: ColorManager.primary, width: AppSize.sH1),
        ),
        // error border Style
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSize.sH6),
          borderSide: BorderSide(color: ColorManager.error, width: AppSize.sH1),
        ),
        // focused Error Border Style
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSize.sH6),
          borderSide: BorderSide(color: ColorManager.primary, width: AppSize.sH1),
        ),
      ),

      appBarTheme: AppBarTheme(
        backgroundColor: ColorManager.primary,
        iconTheme: IconThemeData(color: ColorManager.white),
      ),
    );
