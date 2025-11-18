// ignore_for_file: file_names

part of 'settings_repo_imports.dart';

class SettingsRepository {
  late BuildContext _context;
  late SettingsHttpMethods _settingsHttpMethods;

  SettingsRepository(BuildContext context) {
    _context = context;
    _settingsHttpMethods = SettingsHttpMethods(_context);
  }

  Future<String?> aboutApp() => _settingsHttpMethods.aboutApp();

  Future<String?> terms() async => await _settingsHttpMethods.terms();

  Future<String?> privacyPolicy() async => await _settingsHttpMethods.privacyPolicy();

  Future<String?> contactUs({
    required String userName,
    required String phone,
    required String email,
    required String message,
  }) async =>
      await _settingsHttpMethods.contactUs(userName: userName, phone: phone, email: email, message: message);

  Future<String?> addComplaint({required int type, required String message}) async => await _settingsHttpMethods.addComplaint(type: type, message: message);

  Future<bool> updateUserProfile(ProfileDto model) async => await _settingsHttpMethods.updateUserProfile(model);

  Future<UserModel?> getUserData() async => await _settingsHttpMethods.getUserData();

  Future<List<ShiftModel>?> getSalonShifts(int salonId) async => await _settingsHttpMethods.getSalonShifts(salonId);

  Future<List<SocialModel>?> getSocialMediaContacts() async => await _settingsHttpMethods.getSocialContacts();

  Future<String?> updateSalonShifts(Map<String, dynamic> shifts) async => await _settingsHttpMethods.updateSalonShifts(shifts);

  Future<bool> changeLang() async => await _settingsHttpMethods.changeLang();

  Future<bool> toggleNotifications(bool isAllowed) async => await _settingsHttpMethods.toggleNotifications(isAllowed);

  Future<bool> checkPassword(String oldPassword) async => await _settingsHttpMethods.checkPassword(oldPassword);

  Future<bool> sendCode(String newPhone) async => await _settingsHttpMethods.sendCode(newPhone);

  Future<UserModel?> updatePhone(String newPhone, String code) async => await _settingsHttpMethods.updatePhone(newPhone, code);
}
