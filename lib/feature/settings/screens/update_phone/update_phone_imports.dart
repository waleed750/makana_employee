import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:makanah/core/blocks/generic_cubit/generic_cubit.dart';
import 'package:makanah/core/customs/custom_button_animated.dart';
import 'package:makanah/core/customs/custom_snack_bar.dart';
import 'package:makanah/core/customs/loading_button.dart';
import 'package:makanah/core/extensions/global_state.dart';
import 'package:makanah/core/extensions/translate_ext.dart';
import 'package:makanah/core/navigator/navigator.dart';
import 'package:makanah/core/res/color_manager.dart';
import 'package:makanah/core/utilities/utils_functions/UtilsImports.dart';
import 'package:makanah/feature/settings/screens/update_phone/steps/update_phone_steps_imports.dart';
import 'package:makanah/feature/settings/settings_resources/settings_repo_imports.dart';
import 'package:makanah/widgets/build_bottom_navigation_bar_alternative.dart';
import 'package:makanah/widgets/build_light_appbar.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

part 'update_phone.dart';
part 'update_phone_data.dart';
