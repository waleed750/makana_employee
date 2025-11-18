import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:makanah/core/blocks/generic_cubit/generic_cubit.dart';
import 'package:makanah/core/enums/order_status.dart';
import 'package:makanah/core/extensions/translate_ext.dart';
import 'package:makanah/core/res/color_manager.dart';
import 'package:makanah/core/res/seperator_extension.dart';
import 'package:makanah/core/utilities/generic_data_provider.dart';
import 'package:makanah/feature/logic/models/responses_models/order_model.dart';

import '../../../../../../../core/customs/custom_elevated_button.dart';
import '../../../../../../../core/customs/exeption_view.dart';
import '../../../../../../../core/customs/not_contain_data.dart';
import '../../../../../../../core/extensions/spaced_row.dart';
import '../../../../../../../core/res/values_manager.dart';
import '../../../../../../../widgets/build_order_shimmer_widget.dart';
import '../../provider_main/widgets/customer_main_widgets_imports.dart';
import '../my_reservations_imports.dart';

part 'build_reservations_list_widget.dart';
part 'build_tabbar_widget.dart';
