import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:makanah/widgets/shimmer_widget.dart';

import '../../../../../../core/extensions/spaced_column.dart';
import '../../../../../../core/extensions/spaced_row.dart';
import '../../../../../../core/res/assets_manager.dart';
import '../../../../../../core/res/values_manager.dart';
import '../../../../models/responses_models/shift_model.dart';

class ShiftShimmerWidget extends StatelessWidget {
  const ShiftShimmerWidget(this.index, {super.key});

  final int index;

  @override
  Widget build(BuildContext context) {
    return SpacedColumnExt.withSpacing(
      spacing: AppSize.sH10,
      children: [
        SpacedRowExt.withSpacing(
          spacing: AppSize.sW12,
          children: [
            ...List.filled(
              3,
              Expanded(
                child: ShimmerWidget.horizontal(height: 50.h),
              ),
            ),
            const ShimmerWidget.circular(child: ImageIcon(AssetImage(AssetsManager.unchecked)))
          ],
        ),
        if (index == 0) ...[
          GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 3,
            childAspectRatio: 55 / 15,
            mainAxisSpacing: AppSize.sH10,
            children: DayOfWeek.values
                .map((e) => SpacedRowExt.withSpacing(
                      spacing: AppSize.sW8,
                      children: [
                        ShimmerWidget.circular(child: Image.asset(AssetsManager.checkFilled, width: 15.w, height: 15.w)),
                        ShimmerWidget.horizontal(width: 50.w, height: 15.h),
                      ],
                    ))
                .toList(),
          ),
        ],
      ],
    );
  }
}
