import 'package:flutter/material.dart';

import 'color_manager.dart';
import 'font_manager.dart';
import 'style_manager.dart';

abstract class TextStyleManager {
  // TEXT STYLE FOR BASE

  /// 1 - TEXT LABEL STYLE FOR TEXTFIELD 14
  static final TextStyle labelFieldStyle = mediumFont(
    color: ColorManager.black,
    fontSized: FontSize.s14,
  );

  /// 2 - TEXT HINT STYLE FOR TEXTFIELD 12
  static final TextStyle hintFieldStyle = regularFont(
    color: ColorManager.hints,
    fontSized: FontSize.s12,
  );

  /// 3 - LOADING BUTTON TITLE STYLE 14
  static final TextStyle loadingButtonStyle = boldFont(
    color: ColorManager.white,
    fontSized: FontSize.s14,
  );

  /// 4 - DEFAULT BUTTON TITLE STYLE 14
  static final TextStyle customElevatedButtonStyle = mediumFont(
    color: ColorManager.black,
    fontSized: FontSize.s14,
  );

  /// 5 - DROPDOWN STYLE 12
  static final TextStyle dropDownStyle = boldFont(
    color: ColorManager.primary,
    fontSized: FontSize.s12,
  );

  /// 6 - DROPDOWN ITEM STYLE 12
  static final TextStyle dropdownItemStyle = mediumFont(
    color: ColorManager.fields,
    fontSized: FontSize.s12,
  );

  /// 7 - SEARCH BOX STYLE 12
  static final TextStyle searchBoxStyle = mediumFont(
    color: ColorManager.fields,
    fontSized: FontSize.s12,
  );

  /// 8 - DROPDOWN POPUP STYLE 12
  static final TextStyle popUpDropDownStyle = mediumFont(
    color: ColorManager.black,
    fontSized: FontSize.s12,
  );

  /// 8 - DROPDOWN LABEL STYLE 12
  static final TextStyle dropDownLabelStyle = mediumFont(
    color: ColorManager.fields,
    fontSized: FontSize.s12,
  );

  /// 8 - DROPDOWN HINT STYLE 12
  static final TextStyle dropDownHintStyle = regularFont(
    color: ColorManager.hints,
    fontSized: FontSize.s12,
  );

  /// 9 - SNACKBAR STYLE 12
  static final TextStyle snackBarStyle = mediumFont(
    color: ColorManager.white,
    fontSized: FontSize.s12,
  );

  static final TextStyle errorStyle = regularFont(
    color: Colors.redAccent,
    fontSized: FontSize.s10,
  );
//----------------------------------------- DYNAMIC TEXT STYLE FOR APP ----------------------------------------------
  ///  1 - TEXT STYLE FOR PRIMARY COLOR 12
  static final TextStyle primaryStyle = regularFont(
    color: ColorManager.secondry,
    fontSized: FontSize.s12,
  );

  ///  2 - TEXT STYLE FOR SECONDARY COLOR 16
  static final TextStyle secondryStyle = regularFont(
    color: ColorManager.primary,
    fontSized: FontSize.s16,
  );

  ///  3 - TEXT STYLE FOR titlesStyle COLOR 14
  static final TextStyle titlesStyle = mediumFont(
    color: ColorManager.white,
    fontSized: FontSize.s14,
  );

  ///  3 - TEXT STYLE FOR titleBoldStyle COLOR 22
  static final TextStyle titleBoldStyle = boldFont(
    color: ColorManager.lightprimary,
    fontSized: FontSize.s22,
  );

  ///  4 - TEXT STYLE FOR thirdStyle COLOR 18
  static final TextStyle thirdStyle = regularFont(
    color: ColorManager.third,
    fontSized: FontSize.s18,
  );

  ///  5 - TEXT STYLE FOR SECONDARY COLOR 10
  static final TextStyle tinyStyle = mediumFont(
    color: ColorManager.secondry,
    fontSized: FontSize.s10,
  );

  ///  5 - TEXT STYLE FOR CAPTIONS COLOR 12
  static final TextStyle captionStyle = regularFont(
    color: ColorManager.captionColor,
    fontSized: FontSize.s12,
  );

  ///  6 - TEXT STYLE FOR appBarStyle COLOR 18
  static final TextStyle appBarStyle = mediumFont(
    color: ColorManager.white,
    fontSized: FontSize.s18,
  );

  ///  6 - TEXT STYLE FOR appBarStyle COLOR 18
  static final TextStyle appBarSubStyle = regularFont(
    color: ColorManager.white,
    fontSized: FontSize.s12,
  );

  ///  7 - TEXT STYLE FOR tabBar COLOR 16
  static final TextStyle tabBarStyle = boldFont(
    color: ColorManager.primary,
    fontSized: FontSize.s12,
  );
}
