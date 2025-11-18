part of 'settings_imports.dart';

class SettingsData {
  void toggleNotificationsState(BuildContext context, bool isTurnedOn) async {
    final response = await SettingsRepository(context).toggleNotifications(isTurnedOn);
    if (response) {
      if (!context.mounted) return;
      final user = Utils.getSavedUser(context: context);
      Utils.setCurrentUserData(user.copyWith(isNotificationsAllowed: isTurnedOn), navigate: false);
      Utils.saveUserData(user.copyWith(isNotificationsAllowed: isTurnedOn));
    }
  }
}
