import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:makanah/core/extensions/diabled_focus_node.dart';

import '../res/color_manager.dart';
import '../res/text_style_manager.dart';
import '../res/values_manager.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? label;
  final String? hint, errorText;
  final bool autoFocus;
  final int? maxLines;
  final int? minLines;
  final EdgeInsets? margin;
  final EdgeInsets? contentPadding;
  final TextInputType type;
  final TextInputAction action;
  final BorderRadius? radius;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final Widget? prefixWidget;
  final Widget? suffixWidget;
  final Function()? onTap;
  final Color? enableBorderColor;
  final Color? focusBorderColor;
  final Color? fillColor;
  final Color? hintColor;
  final Color? textColor;
  final int? maxLength;
  final Function(String? value) validate;
  final FieldTypes fieldTypes;
  final Function()? onSubmit;
  final Function(String)? onChange;
  final List<TextInputFormatter>? inputFormatters;
  final AutovalidateMode? autoValidateMode;
  final String? fontFamily;
  final TextDirection? textDirection;
  final TextAlign textAlign;
  final double? hintFontSize;

  const CustomTextField({
    super.key,
    this.label,
    this.hint,
    this.errorText,
    required this.fieldTypes,
    this.controller,
    this.focusNode,
    this.hintFontSize,
    this.textAlign = TextAlign.start,
    this.margin,
    this.autoFocus = false,
    this.contentPadding,
    this.inputFormatters,
    required this.type,
    this.onTap,
    this.radius,
    this.maxLines,
    this.minLines,
    this.maxLength,
    this.suffixWidget,
    this.prefixWidget,
    this.textColor,
    this.fillColor,
    this.hintColor,
    this.prefixIcon,
    this.suffixIcon,
    this.onChange,
    this.textDirection,
    this.fontFamily,
    this.autoValidateMode,
    this.onSubmit,
    required this.action,
    this.enableBorderColor,
    this.focusBorderColor,
    required this.validate,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin ?? EdgeInsets.all(AppMargin.mH1),
      child: Visibility(
        visible: fieldTypes == FieldTypes.clickable,
        replacement: buildFormField(),
        child: buildClickableView(),
      ),
    );
  }

  Widget buildClickableView() {
    return InkWell(
      onTap: onTap,
      child: AbsorbPointer(
        absorbing: true,
        child: buildFormField(),
      ),
    );
  }

  Widget buildFormField() {
    return TextFormField(
      onTapOutside: (event) => FocusManager.instance.primaryFocus?.unfocus(),
      enableInteractiveSelection: fieldTypes != FieldTypes.readonly,
      controller: controller,
      keyboardType: type,
      textInputAction: action,
      enableSuggestions: false,
      autocorrect: false,
      autofocus: autoFocus,
      focusNode: fieldTypes == FieldTypes.readonly ? AlwaysDisabledFocusNode() : focusNode,
      textDirection: textDirection,
      autovalidateMode: autoValidateMode ?? AutovalidateMode.onUserInteraction,
      inputFormatters: inputFormatters ??
          [
            if (maxLength != null) LengthLimitingTextInputFormatter(maxLength), //n is maximum number of characters you want in textfield
          ],
      enabled: fieldTypes != FieldTypes.disable,
      autofillHints: getAutoFillHints(type),
      textAlign: textAlign,
      textAlignVertical: TextAlignVertical.center,
      minLines: minLines,
      maxLines: fieldTypes == FieldTypes.chat
          ? null
          : fieldTypes == FieldTypes.password
              ? 1
              : fieldTypes == FieldTypes.rich
                  ? maxLines
                  : null,
      obscureText: fieldTypes == FieldTypes.password,
      readOnly: fieldTypes == FieldTypes.readonly,
      onEditingComplete: onSubmit,
      onChanged: onChange,
      validator: (value) => validate(value),
      style: TextStyleManager.labelFieldStyle.copyWith(fontSize: hintFontSize, height: 1.4),
      decoration: InputDecoration(
        focusColor: focusBorderColor ?? ColorManager.fields,
        counterStyle: TextStyleManager.labelFieldStyle,
        errorBorder: OutlineInputBorder(
          borderRadius: radius ?? BorderRadius.circular(10),
          borderSide: const BorderSide(
            color: Colors.red,
            width: 1,
          ),
        ),
        errorText: errorText,
        labelText: label,
        hintText: hint,
        labelStyle: TextStyleManager.hintFieldStyle,
        hintStyle: TextStyleManager.hintFieldStyle.copyWith(
          color: hintColor ?? ColorManager.fields,
          fontSize: hintFontSize,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: radius ?? BorderRadius.circular(10),
          borderSide: BorderSide(
            color: enableBorderColor ?? ColorManager.greyWhite,
            width: 1,
          ),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: radius ?? BorderRadius.circular(10),
          borderSide: BorderSide(
            color: enableBorderColor ?? ColorManager.greyWhite,
            width: 1,
          ),
        ),
        filled: true,
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
        fillColor: fillColor ?? ColorManager.white,
        contentPadding: contentPadding,
        prefix: prefixWidget,
        suffix: suffixWidget,
        errorStyle: TextStyleManager.errorStyle,
      ),
    );
  }

  List<String> getAutoFillHints(TextInputType inputType) {
    if (inputType == TextInputType.emailAddress) {
      return [AutofillHints.email];
    } else if (inputType == TextInputType.datetime) {
      return [AutofillHints.birthday];
    } else if (inputType == TextInputType.phone) {
      return [AutofillHints.telephoneNumber];
    } else if (inputType == TextInputType.url) {
      return [AutofillHints.url];
    }
    return [AutofillHints.name, AutofillHints.username];
  }
}

enum FieldTypes { normal, clickable, readonly, chat, password, rich, disable }
