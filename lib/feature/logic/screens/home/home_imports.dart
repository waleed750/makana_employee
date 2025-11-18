import 'package:flutter/material.dart' hide Notification;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:makanah/core/customs/custom_snack_bar.dart';
import 'package:makanah/core/enums/notification.dart';
import 'package:makanah/core/extensions/translate_ext.dart';
import 'package:makanah/core/notifications/firebase_messaging_helper.dart';
import 'package:makanah/core/res/color_manager.dart';
import 'package:makanah/core/utilities/generic_data_provider.dart';
import 'package:makanah/feature/logic/screens/home/widgets/home_widget_imports.dart';

import '../../../../core/blocks/generic_cubit/generic_cubit.dart';
import '../../../../core/enums/order_status.dart';
import 'tabs/my_reservations/my_reservations_imports.dart';
import 'tabs/provider_main/provider_main_imports.dart';
import 'tabs/provider_more/provider_more_imports.dart';

part 'home.dart';
part 'home_data.dart';
