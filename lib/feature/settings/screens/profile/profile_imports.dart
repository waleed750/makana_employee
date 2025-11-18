import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:makanah/core/customs/loading_button.dart';
import 'package:makanah/core/extensions/translate_ext.dart';
import 'package:makanah/core/res/color_manager.dart';
import 'package:makanah/core/res/font_manager.dart';
import 'package:makanah/core/res/text_style_manager.dart';
import 'package:makanah/feature/auth/screens/change_password/change_password_imports.dart';
import 'package:makanah/feature/settings/screens/profile/shifts/shifts_section_imports.dart';
import 'package:makanah/widgets/build_light_appbar.dart';

import '../../../../core/blocks/generic_cubit/generic_cubit.dart';
import '../../../../core/blocks/user_cubit/user_cubit.dart';
import '../../../../core/extensions/global_state.dart';
import '../../../../core/navigator/navigator.dart';
import '../../../../core/res/values_manager.dart';
import '../../../../core/utilities/http/handle_http_methods.dart';
import '../../../../core/utilities/utils_functions/UtilsImports.dart';
import '../../../../widgets/build_bottom_navigation_bar_alternative.dart';
import '../../../auth/models/responses_models/user_model.dart';
import 'personal_data/personal_data_imports.dart';
import 'widgets/profile_widgets_imports.dart';

part 'profile_data.dart';
part 'profile_screen.dart';
part 'profile_view_screen.dart';
