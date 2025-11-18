import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../res/color_manager.dart';
import '../res/constans_manager.dart';
import '../res/text_style_manager.dart';
import '../res/values_manager.dart';
import 'custom_dropDown/CustomDropDown.dart';

class CustomDropdownTextField<T> extends StatelessWidget {
  final dynamic data;
  final GlobalKey? dropKey;
  final String title;
  final String? label;
  final String? hint;
  final String? searchHint;
  final T? selectedItem;
  final Widget? prefixIcon;
  final bool showSelectedItem;
  final EdgeInsets? margin;
  final double? fontSize;
  final double? labelSize;
  final double? textSize;
  final String Function(T item) itemAsString;
  final String? Function(T?) validate;
  final ValueChanged<T?>? onChange;
  final Future<List<T>> Function(String text)? onFind;
  final EdgeInsets? arrowBtnPadding;
  final EdgeInsets? clearBtnPadding;
  final EdgeInsets? contentPadding;
  final bool useName;
  final bool showClearButton;
  final Color? enableColor;
  final Color? fillColor;
  final Color? hintColor;
  final Color? buttonsColor;
  final BorderRadius? radius;
  final DropdownSearchPopupItemBuilder<T>? itemBuilder;

  const CustomDropdownTextField({
    super.key,
    this.label,
    this.hint,
    this.margin,
    required this.validate,
    required this.title,
    this.contentPadding,
    this.prefixIcon,
    this.clearBtnPadding,
    this.arrowBtnPadding,
    this.useName = true,
    this.showClearButton = true,
    this.searchHint,
    required this.itemAsString,
    this.onChange,
    this.fontSize,
    this.textSize,
    this.labelSize,
    this.hintColor,
    this.fillColor,
    this.buttonsColor,
    this.itemBuilder,
    this.onFind,
    this.dropKey,
    this.data,
    this.enableColor,
    this.selectedItem,
    this.radius,
    this.showSelectedItem = false,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownSearch<T>(
      key: dropKey,
      mode: Mode.BOTTOM_SHEET,
      isFilteredOnline: false,
      maxHeight: MediaQuery.of(context).size.height * .4,
      label: label,
      items: data,
      onFind: onFind,
      validator: validate,
      onChanged: onChange,
      showSearchBox: true,
      showClearButton: showClearButton,
      popupItemBuilder: itemBuilder,
      clearButton: Padding(
        padding: clearBtnPadding ?? EdgeInsets.symmetric(horizontal: AppPadding.pW5),
        child: Icon(
          Icons.clear,
          size: AppSize.sH20,
          color: buttonsColor ?? ColorManager.black,
        ),
      ),
      dropDownButton: Padding(
        padding: arrowBtnPadding ?? EdgeInsets.symmetric(horizontal: AppPadding.pW5),
        child: Icon(
          Icons.arrow_drop_down,
          size: AppSize.sH25,
          color: buttonsColor ?? Colors.black,
        ),
      ),
      selectedItem: selectedItem,
      itemAsString: itemAsString,
      showSelectedItem: showSelectedItem,
      style: TextStyleManager.dropDownStyle,
      itemStyle: TextStyleManager.dropdownItemStyle,
      searchBoxStyle: TextStyleManager.searchBoxStyle,
      searchBoxDecoration: InputDecoration(
        fillColor: ColorManager.white,
        filled: true,
        errorStyle: TextStyleManager.errorStyle,
        errorBorder: OutlineInputBorder(
          borderRadius: radius ?? BorderRadius.circular(10),
          borderSide: const BorderSide(
            color: Colors.red,
            width: 1,
          ),
        ),
      ),
      popupTitle: Container(
        height: AppSize.sH50,
        decoration: BoxDecoration(
          color: ColorManager.primary,
        ),
        child: Center(
          child: Text(
            label != null ? label! : hint ?? ConstantsManager.empty,
            style: TextStyleManager.popUpDropDownStyle,
          ),
        ),
      ),
      dropdownSearchDecoration: InputDecoration(
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: Colors.transparent,
            width: AppSize.sW1,
          ),
          borderRadius: radius ?? BorderRadius.circular(10.r),
        ),
        errorStyle: TextStyleManager.errorStyle,
        focusedErrorBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: Colors.red,
            width: AppSize.sW1,
          ),
          borderRadius: radius ?? BorderRadius.circular(10.r),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: radius ?? BorderRadius.circular(10),
          borderSide: const BorderSide(
            color: Colors.red,
            width: 1,
          ),
        ),
        // label: Text(
        //   label ?? ConstansManager.empty,
        //   style: TextStyleManager.dropDownLabelStyle,
        // ),
        hintText: hint,
        hintStyle: TextStyleManager.dropDownHintStyle,
        fillColor: fillColor,
        border: OutlineInputBorder(
          borderSide: BorderSide(
            color: Colors.transparent,
            width: AppSize.sW1,
          ),
          borderRadius: radius ?? BorderRadius.circular(10.r),
        ),
        filled: true,
        prefixIcon: prefixIcon,
        contentPadding: contentPadding ??
            EdgeInsets.symmetric(
              horizontal: AppPadding.pW10,
              vertical: AppPadding.pH12,
            ),
      ),
    );
  }
}
