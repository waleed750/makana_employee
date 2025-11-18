import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:makanah/core/blocks/notifications_count_cubit/notifications_count_cubit.dart';
import 'package:makanah/core/customs/exeption_view.dart';
import 'package:makanah/core/extensions/translate_ext.dart';
import 'package:makanah/core/res/values_manager.dart';
import 'package:makanah/core/utilities/generic_data_provider.dart';
import 'package:makanah/core/utilities/utils_functions/network_info.dart';
import 'package:makanah/feature/logic/models/responses_models/pagination_model.dart';
import 'package:makanah/feature/logic/screens/notifications/widgets/build_notification_shimmer_widget.dart';
import 'package:makanah/widgets/build_light_appbar.dart';

import '../../../../core/blocks/generic_cubit/generic_cubit.dart';
import '../../logic_resources/logic_repo_imports.dart';
import '../../models/responses_models/notification_model.dart';
import 'widgets/notification_widgets_imports.dart';

part 'notifications_data.dart';
part 'notifications_view.dart';
