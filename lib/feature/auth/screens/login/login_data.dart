part of 'login_imports.dart';

class LoginData {
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  GlobalKey<CustomButtonState> btnKey = GlobalKey<CustomButtonState>();
  GenericBloc<bool> passwordBloc = GenericBloc(true);
  TextEditingController password = TextEditingController();
  TextEditingController phone = TextEditingController();

  void userLogin(BuildContext context) async {
    FocusScope.of(context).requestFocus(FocusNode());
    if (formKey.currentState!.validate()) {
      btnKey.currentState!.animateForward();
      String phoneEn = Utils.convertDigitsToLatin(phone.text);
      String passEn = Utils.convertDigitsToLatin(password.text);
      await AuthRepository(context).userLogin(phoneEn, passEn);
      btnKey.currentState?.animateReverse();
    }
  }

  Future<bool> manipulateLoginData(BuildContext context, dynamic data, String deviceId) async {
    if (data != null) {
      if (data['isSuccess']) {
        log("message :  $data");
        final userData = data["data"];
        try {
          await Utils.setDeviceId(deviceId);
          UserModel user = UserModel.fromJson(userData);
          user = user.copyWith(lang: Go.navigatorKey.currentContext?.read<LangCubit>().state.locale.languageCode);
          GlobalState.instance.set("token", user.token);
          await Utils.saveUserData(user);
          Utils.setCurrentUserData(user);
          return true;
        } catch (e) {
          log(e.toString());
          return false;
        }
      } else {
        log("message :  $data");
        return false;
      }
    } else {
      return false;
    }
  }
}
