import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:makanah/core/extensions/inherited_context.dart';
import 'package:makanah/core/res/assets_manager.dart';

class BuildSliverAppbar extends StatelessWidget implements PreferredSizeWidget {
  const BuildSliverAppbar({
    super.key,
    this.collapsedHeight,
    this.expandedHeight,
    this.pinned = true,
  });

  final double? collapsedHeight;
  final double? expandedHeight;

  final bool pinned;

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      expandedHeight: expandedHeight ?? 160.h,
      collapsedHeight: collapsedHeight ?? 100.h,
      centerTitle: true,
      pinned: pinned,
      automaticallyImplyLeading: false,
      flexibleSpace: FlexibleSpaceBar(
        expandedTitleScale: 1.1,
        titlePadding: EdgeInsets.only(top: context.viewPadding.top + 10.h, bottom: 30.h),
        title: Row(
          children: [
            Expanded(
              child: context.canPop ? BackButton(color: Theme.of(context).appBarTheme.iconTheme?.color) : const SizedBox(),
            ),
            Expanded(flex: 2, child: Image.asset(AssetsManager.logo, height: 90.h, width: 156.w)),
            const Expanded(child: SizedBox()),
          ],
        ),
        centerTitle: true,
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(190.h);
}
