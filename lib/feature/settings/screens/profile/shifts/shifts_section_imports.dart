import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:makanah/core/blocks/generic_cubit/generic_cubit.dart';
import 'package:makanah/core/customs/custom_loading.dart';
import 'package:makanah/core/customs/custom_snack_bar.dart';
import 'package:makanah/core/customs/not_contain_data.dart';
import 'package:makanah/core/extensions/inherited_context.dart';
import 'package:makanah/core/extensions/translate_ext.dart';
import 'package:makanah/core/res/values_manager.dart';
import 'package:makanah/feature/settings/models/responses_models/shift_model.dart';
import 'package:makanah/feature/settings/screens/profile/shifts/widgets/shifts_widgets_imports.dart';
import 'package:makanah/feature/settings/settings_resources/settings_repo_imports.dart';

import '../../../../../core/customs/exeption_view.dart';
import '../../../../../core/utilities/utils_functions/network_info.dart';
import 'widgets/shift_shimmer_widget.dart';

part 'shifts_data.dart';
part 'shifts_section.dart';
