import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:makanah/core/extensions/translate_ext.dart';
import 'package:makanah/core/extensions/validator.dart';
import 'package:makanah/core/res/assets_manager.dart';
import 'package:makanah/core/res/color_manager.dart';
import 'package:makanah/core/res/text_style_manager.dart';
import 'package:makanah/feature/settings/screens/profile/personal_data/personal_data_imports.dart';

import '../../../../../../core/blocks/generic_cubit/generic_cubit.dart';
import '../../../../../../core/blocks/user_cubit/user_cubit.dart';
import '../../../../../../core/customs/custom_text_field.dart';

part 'build_profile_input.dart';
part 'build_profile_pic.dart';
