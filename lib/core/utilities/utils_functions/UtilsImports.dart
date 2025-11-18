// ignore_for_file: file_names, depend_on_referenced_packages

import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:image/image.dart' as ui;
import 'package:image_picker/image_picker.dart';
import 'package:makanah/core/enums/order_status.dart';
import 'package:path_provider/path_provider.dart';
// import 'package:share/share.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../feature/auth/models/responses_models/user_model.dart';
import '../../blocks/auth_cubit/auth_cubit.dart';
import '../../blocks/lang_cubit/lang_cubit.dart';
import '../../blocks/user_cubit/user_cubit.dart';
import '../../customs/custom_loading.dart';
import '../../customs/custom_snack_bar.dart';
import '../../extensions/global_state.dart';
import '../../navigator/named_routes.dart';
import '../../navigator/navigator.dart';

part 'utils.dart';
