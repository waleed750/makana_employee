// ignore_for_file: depend_on_referenced_packages

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

import '../res/color_manager.dart';
import '../res/values_manager.dart';

class CustomLoading {
  static showLoadingView() {
    return Center(
      child: SpinKitFadingCube(
        color: ColorManager.secondary,
        size: AppSize.sH60,
      ),
    );
  }

  static showLoadingDialog([bool dismissOnTap = false]) {
    return EasyLoading.show(
      indicator: SizedBox(
        height: AppSize.sH60,
        width: AppSize.sW60,
        child: SpinKitFadingCube(
          color: ColorManager.secondary,
        ),
      ),
      dismissOnTap: dismissOnTap,
      status: "Loading",
    );
  }

  static dismissLoading({Color? color}) {
    return EasyLoading.dismiss(animation: true);
  }
}
