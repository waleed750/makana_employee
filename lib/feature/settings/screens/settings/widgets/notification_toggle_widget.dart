part of '../settings_imports.dart';

class NotificationToggleWidget extends StatelessWidget {
  const NotificationToggleWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UserCubit, UserState>(
      builder: (context, userState) {
        return AdvancedSwitch(
          value: userState.model.isNotificationsAllowed,
          inactiveColor: ColorManager.lightGrey3,
          onChanged: (isTurnedOn) => SettingsData().toggleNotificationsState(context, isTurnedOn),
          activeColor: ColorManager.secondary,
          thumbMargin: EdgeInsets.all((2.5 / 22) * 22.h),
          width: 40.w,
          height: 22.h,
        );
      },
    );
  }
}
