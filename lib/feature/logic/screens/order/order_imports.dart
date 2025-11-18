import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:makanah/core/blocks/generic_cubit/generic_cubit.dart';
import 'package:makanah/core/customs/custom_loading.dart';
import 'package:makanah/core/customs/custom_snack_bar.dart';
import 'package:makanah/core/downloader/flutter_downloader_helper.dart';
import 'package:makanah/core/enums/order_status.dart';
import 'package:makanah/core/extensions/translate_ext.dart';
import 'package:makanah/core/navigator/navigator.dart';
import 'package:makanah/core/utilities/generic_data_provider.dart';
import 'package:makanah/feature/logic/logic_resources/logic_repo_imports.dart';
import 'package:makanah/feature/logic/models/responses_models/invoice_details.dart';
import 'package:makanah/widgets/build_light_appbar.dart';

import '../../../../core/customs/custom_button_animated.dart';
import '../../../../core/navigator/named_routes.dart';
import '../../../../core/res/color_manager.dart';
import '../../../../core/res/values_manager.dart';
import '../../../../widgets/build_sliver_appbar.dart';
import '../../models/responses_models/order_model.dart';
import 'widgets/order_widgets_imports.dart';

part 'order_data.dart';
part 'order_invoice_view.dart';
part 'order_view.dart';
