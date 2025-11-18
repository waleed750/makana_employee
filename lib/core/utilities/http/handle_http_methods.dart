import 'dart:developer';

import 'package:flutter/material.dart';

import '../../customs/custom_loading.dart';
import '../../customs/custom_snack_bar.dart';
import '../utils_functions/UtilsImports.dart';

class HandleData {
  HandleData._();

  static final HandleData instance = HandleData._();

  failure(dynamic data, BuildContext context) {
    switch (data["key"]) {
      case 'fail':
      case 'exception':
      case 'notapproved':
        CustomLoading.dismissLoading();
        showSnackBar(data['message'], backgroundColor: Colors.red);
        return data['message'];
      case 'blocked':
      case 'unauthenticated':
        CustomLoading.dismissLoading();
        Utils.unAuthFunc(context);
        showSnackBar(data['message'], backgroundColor: Colors.red);
        return data['message'];
      case 'needActive':
        CustomLoading.dismissLoading();
        Utils.needActiveFunc(context);
        showSnackBar(data['message'], backgroundColor: Colors.red);
        return data['message'];
      default:
        return null;
    }
  }

  /// ********************* post Request ************************
  handlePostData(dynamic data, BuildContext context, {bool fullData = true}) {
    if (data["key"] == "success") {
      CustomLoading.dismissLoading();
      log("++++++++++++++++++++++++++++++++ data ${data.toString()}");
      if (fullData) {
        return data;
      }
      return data["data"];
    } else {
      log("++++++++++++++++++++++++++++++++ failed data ${data.toString()}");
      return failure(data, context);
    }
  }

  /// ********************* get Request ************************
  handleGetData(dynamic data, BuildContext context, {bool fullData = false}) {
    if (data["key"] == "success") {
      if (fullData) {
        return data;
      }
      return data["data"];
    } else {
      log("++++++++++++++++++++++++++++++++ failed data ${data.toString()}");
      return failure(data, context);
    }
  }
}
