import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:makanah/core/blocks/notifications_count_cubit/notifications_count_cubit.dart';
import 'package:makanah/core/extensions/inherited_context.dart';
import 'package:makanah/core/res/assets_manager.dart';

import '../../core/navigator/named_routes.dart';
import '../../core/navigator/navigator.dart';
import '../../core/res/color_manager.dart';
import '../../core/res/values_manager.dart';

class BuildNotificationIcon extends StatelessWidget {
  const BuildNotificationIcon({super.key});

  @override
  Widget build(BuildContext context) {
    bool auth = context.isAuthenticated || true;
    return Offstage(
      offstage: !auth,
      child: BlocBuilder<NotificationsCountCubit, NotificationsCountState>(
        builder: (context, state) {
          return InkWell(
            onTap: () => Go.toNamed(NamedRoutes.notifications),
            child: Container(
              padding: EdgeInsetsDirectional.only(end: AppPadding.pH16),
              child: Center(
                child: Badge.count(
                  count: state.count,
                  isLabelVisible: state.count > 0,
                  child: ImageIcon(
                    const AssetImage(AssetsManager.notification),
                    color: ColorManager.white,
                    size: 20.r,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
