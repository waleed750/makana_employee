import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:makanah/core/enums/order_status.dart';
import 'package:makanah/core/extensions/inherited_context.dart';
import 'package:makanah/core/extensions/translate_ext.dart';
import 'package:makanah/core/res/assets_manager.dart';
import 'package:makanah/core/res/text_style_manager.dart';
import 'package:makanah/core/utilities/generic_data_provider.dart';
import 'package:makanah/core/utilities/utils_functions/network_info.dart';
import 'package:makanah/feature/logic/logic_resources/logic_repo_imports.dart';
import 'package:makanah/feature/logic/models/responses_models/pagination_model.dart';

import '../../../../../../core/blocks/generic_cubit/generic_cubit.dart';
import '../../../../../../core/res/values_manager.dart';
import '../../../../../../widgets/build_notification_icon.dart';
import '../../../../../../widgets/general_scaffold.dart';
import '../../../../models/responses_models/order_model.dart';
import 'widgets/customer_main_widgets_imports.dart';

part 'provider_main.dart';
part 'provider_main_data.dart';
