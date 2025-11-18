import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:makanah/core/blocks/generic_cubit/generic_cubit.dart';
import 'package:makanah/core/customs/exeption_view.dart';
import 'package:makanah/core/customs/not_contain_data.dart';
import 'package:makanah/core/enums/order_status.dart';
import 'package:makanah/core/extensions/translate_ext.dart';
import 'package:makanah/core/navigator/named_routes.dart';
import 'package:makanah/core/navigator/navigator.dart';
import 'package:makanah/core/res/color_manager.dart';
import 'package:makanah/core/res/font_manager.dart';
import 'package:makanah/core/res/text_style_manager.dart';
import 'package:makanah/core/utilities/generic_data_provider.dart';
import 'package:makanah/feature/logic/screens/home/tabs/my_reservations/my_reservations_imports.dart';
import 'package:makanah/widgets/build_order_shimmer_widget.dart';

import '../../../../../../../core/res/values_manager.dart';
import '../../../../../models/responses_models/order_model.dart';
import '../provider_main_imports.dart';

part '../../../../../../../widgets/build_order_widget.dart';
part 'build_orders_list_widget.dart';
