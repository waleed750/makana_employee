// ignore_for_file: file_names

import 'dart:developer';
import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:makanah/core/extensions/inherited_context.dart';

import '../../../core/customs/custom_loading.dart';
import '../../../core/extensions/global_state.dart';
import '../../../core/navigator/named_routes.dart';
import '../../../core/navigator/navigator.dart';
import '../../../core/utilities/http/generic_http.dart';
import '../../../core/utilities/http/handle_http_methods.dart';
import '../../../core/utilities/utils_functions/ApiNames.dart';
import '../../../core/utilities/utils_functions/UtilsImports.dart';
import '../screens/login/login_imports.dart';

part 'auth_http_methods.dart';
part 'auth_repository.dart';
