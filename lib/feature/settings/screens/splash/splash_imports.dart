import 'dart:async';
import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:makanah/core/navigator/named_routes.dart';
import 'package:makanah/core/notifications/firebase_messaging_helper.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/blocks/auth_cubit/auth_cubit.dart';
import '../../../../core/extensions/global_state.dart';
import '../../../../core/navigator/navigator.dart';
import '../../../../core/res/assets_manager.dart';
import '../../../../core/res/color_manager.dart';
import '../../../../core/res/constans_manager.dart';
import '../../../../core/utilities/utils_functions/UtilsImports.dart';
import '../../../auth/models/responses_models/user_model.dart';

part 'splash_data.dart';
part 'splash_view.dart';
