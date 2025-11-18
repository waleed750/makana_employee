import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../localization/localization_methods.dart';
import '../navigator/navigator.dart';
import '../res/color_manager.dart';
import '../res/constans_manager.dart';
import '../res/text_style_manager.dart';

void showSnackBar(
  String message, {
  Color? backgroundColor,
  Color? textColor = Colors.black,
  bool isPersistent = false,
  String? actionText,
  bool showAction = true,
  VoidCallback? onActionPressed,
  Function(SnackBarClosedReason)? onDismissed,
}) {
  final snackBar = SnackBar(
    duration: Duration(
      seconds: isPersistent ? 24 * 60 * 60 : ConstantsManager.snackBarDuration,
    ),
    content: Text(
      message,
      style: TextStyleManager.snackBarStyle.copyWith(color: textColor),
    ),
    backgroundColor: backgroundColor ?? ColorManager.white,
    behavior: SnackBarBehavior.floating,
    elevation: ConstantsManager.snackBarElevation,
    action: !showAction
        ? null
        : SnackBarAction(
            label: actionText ?? tr(Go.navigatorKey.currentContext!, "cancel"),
            disabledTextColor: ColorManager.grey,
            textColor: ColorManager.black,
            onPressed: () {
              if (onActionPressed != null) {
                onActionPressed.call();
              } else {
                ScaffoldMessenger.of(Go.navigatorKey.currentContext!).clearSnackBars();
              }
            },
          ),
  );
  ScaffoldMessenger.of(Go.navigatorKey.currentContext!).showSnackBar(snackBar).closed.then(
    (reason) {
      if (onDismissed != null) {
        onDismissed.call(reason);
      }
    },
  );
}

void showSimpleToast({required String msg, Color? color, Color? textColor}) async {
  await Fluttertoast.showToast(
    msg: msg,
    toastLength: Toast.LENGTH_SHORT,
    gravity: ToastGravity.BOTTOM,
    backgroundColor: color ?? ColorManager.primary,
    textColor: textColor ?? Colors.white,
    fontSize: 16.0,
  );
}
