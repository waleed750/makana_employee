// ignore_for_file: file_names

part of 'auth_repo_imports.dart';

class AuthRepository {
  late BuildContext _context;
  late AuthHttpMethods _generalHttpMethods;

  AuthRepository(BuildContext context) {
    _context = context;
    _generalHttpMethods = AuthHttpMethods(_context);
  }

  Future<bool> userLogin(String phone, String pass) async => await _generalHttpMethods.userLogin(phone, pass);

  Future<bool> resendCode(String phone) async => await _generalHttpMethods.resendCode(phone);

  Future<String?> checkCode(String userId, String code) async => await _generalHttpMethods.checkCode(userId, code);

  Future<Map<String, dynamic>> updatePassword({required String password, required String oldPassword}) async =>
      await _generalHttpMethods.updatePassword(password, oldPassword);

  Future<String?> forgetPassword(String phone) async => await _generalHttpMethods.forgetPassword(phone);

  Future<String?> resetUserPassword(String userId, String pass) async => await _generalHttpMethods.resetUserPassword(userId, pass);
}
