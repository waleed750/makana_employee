part of 'notification_widgets_imports.dart';

class BuildNotificationItem extends StatelessWidget {
  final NotificationsData notificationsData;
  final NotificationBodyModel notification;

  const BuildNotificationItem({
    super.key,
    required this.notificationsData,
    required this.notification,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => NotificationNavigationHelper.navigateOnNotificationWidgetTap(notification.toMap()),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: AppSize.sW16, vertical: AppSize.sH10),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(AppSize.sH6),
        ),
        child: IntrinsicHeight(
          child: Row(
            children: [
              Image.asset(
                AssetsManager.blackLogo,
                height: 60,
                width: 60,
                errorBuilder: (context, error, trace) => const SizedBox(height: 60, width: 60, child: Icon(Icons.info)),
              ),
              SizedBox(width: AppSize.sH25),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            notification.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyleManager.titlesStyle.copyWith(color: ColorManager.black),
                          ),
                        ),
                        GestureDetector(
                          onTap: () => notificationsData.deleteNotification(notification.id),
                          child: ImageIcon(
                            const AssetImage(AssetsManager.trash),
                            color: ColorManager.red,
                            size: 14,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          notification.text,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyleManager.tinyStyle.copyWith(
                            color: ColorManager.black,
                            fontSize: FontSize.s12,
                          ),
                        ),
                        Text(
                          intl.DateFormat.jm().format(notification.createdAt),
                          textDirection: TextDirection.ltr,
                          style: TextStyleManager.tinyStyle.copyWith(
                            color: ColorManager.black,
                            fontSize: FontSize.s12,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
