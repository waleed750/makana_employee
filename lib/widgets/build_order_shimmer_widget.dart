import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:makanah/core/res/color_manager.dart';
import 'package:makanah/widgets/shimmer_widget.dart';

import '../core/res/values_manager.dart';

class BuildOrderShimmerWidget extends StatelessWidget {
  const BuildOrderShimmerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 74.h,
      padding: EdgeInsets.symmetric(horizontal: AppSize.sW16, vertical: AppSize.sH10),
      width: double.infinity,
      decoration: BoxDecoration(
        color: ColorManager.grey.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppSize.sH5),
      ),
      child: Row(
        children: [
          ShimmerWidget.horizontal(height: 54.h, width: 54.w),
          SizedBox(width: AppSize.sW10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ShimmerWidget.horizontal(width: 100.w, height: 15.h),
                    ShimmerWidget.horizontal(width: 40.w, height: 15.h),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ShimmerWidget.horizontal(width: 60.w, height: 15.h),
                    ShimmerWidget.horizontal(width: 80.w, height: 15.h),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
