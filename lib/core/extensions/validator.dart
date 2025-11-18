import 'package:flutter/material.dart';
import 'package:makanah/core/extensions/translate_ext.dart';

import '../localization/localization_methods.dart';

extension Validator on String {
  String? noValidate() {
    return null;
  }

  String? validateEmpty(BuildContext context, {String? message}) {
    if (trim().isEmpty) {
      return message ?? tr(context, "fill_field");
    }
    return null;
  }

  String? validatePassword(BuildContext context, {String? message}) {
    if (trim().isEmpty) {
      return message ?? tr(context, "fill_field");
    } else if (length < 6) {
      return message ?? tr(context, "passValidation");
    }
    return null;
  }

  String? validateEmail(BuildContext context, {String? message}) {
    if (trim().isEmpty) {
      return message ?? tr(context, "fill_field");
    } else if (!RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+").hasMatch(this)) {
      return message ?? tr(context, "mailValidation");
    }
    return null;
  }

  String? validateEmailORNull(BuildContext context, {String? message}) {
    if (trim().isNotEmpty) {
      if (!RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+").hasMatch(this)) {
        return message ?? tr(context, "mailValidation");
      }
    }
    return null;
  }

  String? validatePhone(BuildContext context, {String? message}) {
    if (trim().isEmpty) {
      return message ?? tr(context, "fill_field");
    } else if (!RegExp(r'(^\+[0-9]{2}|^\+[0-9]{2}\(0\)|^\(\+[0-9]{2}\)\(0\)|^00[0-9]{2}|^0)([0-9]{9}$|[0-9\-\s]{10}$)').hasMatch(this) || length < 10) {
      return message ?? tr(context, "phoneValidation");
    }
    return null;
  }

  String? validatePasswordConfirm(BuildContext context, {required String pass, String? message}) {
    if (trim().isEmpty) {
      return message ?? tr(context, "fill_field");
    } else if (this != pass) {
      return message ?? tr(context, "confirmValidation");
    }
    return null;
  }
}

String? validateDropDown(dynamic value, {String? message}) {
  if (value == null) {
    return message ?? "fill_field".tr();
  }
  return null;
}

// extension ValidatorDrop<DataType> on DataType {
//   String? validateDropDown(BuildContext context, {String? message}) {
//     if (this == null) {
//       return message ?? tr(context, "fill_field");
//     }
//     return null;
//   }
