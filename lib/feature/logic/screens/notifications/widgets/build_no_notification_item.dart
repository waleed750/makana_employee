part of 'notification_widgets_imports.dart';

class BuildNoNotificationItem extends StatelessWidget {
  const BuildNoNotificationItem({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
        child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.notifications_off_outlined, size: 80.sp, color: ColorManager.grey),
        SizedBox(height: 30.h),
        Text(
          "no_notifications".tr(),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyleManager.titlesStyle.copyWith(
            color: ColorManager.grey,
            fontSize: 14.sp,
          ),
        ),
      ],
    ));
  }
}
