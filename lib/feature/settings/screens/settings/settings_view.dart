part of 'settings_imports.dart';

class Settings extends StatelessWidget {
  const Settings({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: BuildLightAppBar(title: "settings".tr(context: context)),
      body: Padding(
        padding: EdgeInsets.symmetric(vertical: AppPadding.pH20, horizontal: AppPadding.pW16),
        child: MoreSection(
          spacing: AppSize.sH15,
          items: [
            {
              "title": "edit_info".tr(context: context),
              "icon": AssetsManager.edit_user,
              "namedRoute": NamedRoutes.updateProfile,
            },
            {
              "title": "change_phone".tr(context: context),
              "icon": AssetsManager.call,
              "namedRoute": NamedRoutes.updatePhone,
            },
            {
              "title": "notifications".tr(context: context),
              "icon": AssetsManager.notifications,
              "trailing": const NotificationToggleWidget(),
            },
          ],
        ),
      ),
    );
  }
}
