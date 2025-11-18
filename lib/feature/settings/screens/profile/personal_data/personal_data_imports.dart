import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:makanah/core/customs/custom_snack_bar.dart';
import 'package:makanah/core/extensions/global_state.dart';
import 'package:makanah/core/extensions/inherited_context.dart';
import 'package:makanah/core/extensions/translate_ext.dart';
import 'package:makanah/core/res/color_manager.dart';
import 'package:makanah/feature/auth/models/responses_models/user_model.dart';

import '../../../../../core/blocks/generic_cubit/generic_cubit.dart';
import '../../../../../core/blocks/user_cubit/user_cubit.dart';
import '../../../../../core/customs/custom_button_animated.dart';
import '../../../../../core/utilities/utils_functions/UtilsImports.dart';
import '../../../../../core/utilities/utils_functions/network_info.dart';
import '../../../../logic/models/dto/profile_dto.dart';
import '../../../settings_resources/settings_repo_imports.dart';
import 'widgets/build_profile_w_imports.dart';

part 'personal_data_data.dart';
part 'personal_data_section.dart';
