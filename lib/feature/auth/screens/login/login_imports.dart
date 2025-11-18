import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:makanah/core/extensions/translate_ext.dart';
import 'package:makanah/core/res/values_manager.dart';

import '../../../../core/blocks/generic_cubit/generic_cubit.dart';
import '../../../../core/blocks/lang_cubit/lang_cubit.dart';
import '../../../../core/customs/custom_button_animated.dart';
import '../../../../core/extensions/global_state.dart';
import '../../../../core/navigator/navigator.dart';
import '../../../../core/res/text_style_manager.dart';
import '../../../../core/utilities/generic_data_provider.dart';
import '../../../../core/utilities/utils_functions/UtilsImports.dart';
import '../../../../widgets/build_sliver_appbar.dart';
import '../../auth_resources/auth_repo_imports.dart';
import '../../models/responses_models/user_model.dart';
import 'widgets/login_widgets_imports.dart';

part 'login.dart';
part 'login_data.dart';
