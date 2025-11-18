part of 'update_phone_imports.dart';

class UpdatePhoneData {
  final BuildContext context;

  UpdatePhoneData(this.context);

  GlobalKey<CustomButtonState> buttonController = GlobalKey<CustomButtonState>();

  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController newPhoneController = TextEditingController();
  final TextEditingController codeController = TextEditingController();
  StreamController<ErrorAnimationType> errorController = StreamController<ErrorAnimationType>();

  GenericBloc<int> stepsBloc = GenericBloc<int>(0);

  void onStepChanged() {
    if (!formKey.currentState!.validate()) return;
    switch (stepsBloc.state.data) {
      case 0:
        checkPassword();
        break;
      case 1:
        sendCode();
        break;
      case 2:
        updatePhone();
        break;
    }
  }

  void checkPassword() async {
    buttonController.currentState!.animateForward();
    final result = await SettingsRepository(context).checkPassword(passwordController.text);
    buttonController.currentState!.animateReverse();

    if (result) {
      formKey.currentState!.reset();
      stepsBloc.onUpdateData(1);
    }
  }

  void sendCode() async {
    buttonController.currentState!.animateForward();
    final result = await SettingsRepository(context).sendCode(newPhoneController.text);
    buttonController.currentState!.animateReverse();
    if (result) {
      showSimpleToast(msg: "otp_sent".tr());
      formKey.currentState!.save();
      stepsBloc.onUpdateData(2);
    }
  }

  void updatePhone() async {
    if (codeController.text.isEmpty) {
      errorController.add(ErrorAnimationType.shake);
      showSnackBar("code_required".tr(), textColor: ColorManager.error);
      return;
    }
    buttonController.currentState!.animateForward();
    final newUser = await SettingsRepository(context).updatePhone(newPhoneController.text, codeController.text);
    buttonController.currentState!.animateReverse();
    if (newUser != null) {
      final token = GlobalState.instance.get("token");
      Utils.setCurrentUserData(newUser.copyWith(token: token), navigate: false);
      Utils.saveUserData(newUser.copyWith(token: token));
      Go.back();
    }
  }
}
