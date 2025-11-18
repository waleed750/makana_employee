// ignore_for_file: file_names

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:makanah/core/customs/custom_snack_bar.dart';
import 'package:makanah/core/extensions/inherited_context.dart';
import 'package:makanah/feature/auth/models/responses_models/user_model.dart';
import 'package:makanah/feature/settings/models/responses_models/shift_model.dart';
import 'package:makanah/feature/settings/models/responses_models/social_model.dart';

import '../../../core/blocks/lang_cubit/lang_cubit.dart';
import '../../../core/utilities/http/generic_http.dart';
import '../../../core/utilities/http/handle_http_methods.dart';
import '../../../core/utilities/utils_functions/ApiNames.dart';
import '../../logic/models/dto/profile_dto.dart';
import '../screens/profile/profile_imports.dart';

part 'settings_http_methods.dart';
part 'settings_repository.dart';
