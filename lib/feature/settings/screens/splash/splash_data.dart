// ignore_for_file: use_build_context_synchronously

part of 'splash_imports.dart';

class SplashData {
  Timer? _timer;

  void loadSplash(BuildContext context) async {
    _timer = Timer(
      const Duration(seconds: ConstantsManager.splashTime),
      () {
        FirebaseMessagingHelper.instance.initialize();
        manipulateSplashData(context);
      },
    );
  }

  Future<void> manipulateSplashData(BuildContext context) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    GlobalState.instance.set("token", "");
    var strUser = prefs.get("user");
    log("SAVED USER: $strUser");
    if (strUser != null) {
      UserModel data = UserModel.fromJson(json.decode("$strUser"));
      log("USER DATA: ${data.toJson()}");
      GlobalState.instance.set("token", data.token);
      log("TOKEN : ${GlobalState.instance.get("token")}");
      Utils.changeLanguage(data.lang, context);
      Utils.setCurrentUserData(data);
    } else {
      Go.navigatorKey.currentContext!.read<AuthCubit>().onUpdateAuth(false);
      Utils.changeLanguage("ar", context);
      Go.offAllNamed(NamedRoutes.selectLang);
    }
  }

  void dispose() {
    _timer?.cancel();
  }
}
