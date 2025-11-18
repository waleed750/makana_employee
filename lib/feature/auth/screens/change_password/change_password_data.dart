part of 'change_password_imports.dart';

class ChangePasswordData {
  late GlobalKey<ScaffoldState> scaffold = GlobalKey<ScaffoldState>();
  late GlobalKey<FormState> formKey = GlobalKey<FormState>();
  late GlobalKey<CustomButtonState> btnKey = GlobalKey();

  TextEditingController oldPassword = TextEditingController();
  TextEditingController newPassword = TextEditingController();
  TextEditingController confirmNewPassword = TextEditingController();
  GenericBloc<String?> oldPasswordError = GenericBloc(null);
  GenericBloc<String?> newPasswordError = GenericBloc(null);
  GenericBloc<bool> showCurrentPassBloc = GenericBloc(true);
  GenericBloc<bool> showNewPassBloc = GenericBloc(true);
  GenericBloc<bool> showConfirmNewPassBloc = GenericBloc(true);

  void dispose() {
    oldPassword.dispose();
    newPassword.dispose();
    confirmNewPassword.dispose();
    showCurrentPassBloc.close();
    showNewPassBloc.close();
    showConfirmNewPassBloc.close();
  }

  void setChangePassword(BuildContext context) async {
    oldPasswordError.onUpdateToInitState(null);
    newPasswordError.onUpdateToInitState(null);
    if (formKey.currentState!.validate()) {
      if (await NetworkInfoImpl().isConnected) {
        btnKey.currentState?.animateForward();
        if (!context.mounted) return;
        final response = await AuthRepository(context).updatePassword(oldPassword: oldPassword.text, password: newPassword.text);
        btnKey.currentState?.animateReverse();
        if (response['isSuccess']) {
          showSimpleToast(msg: response['message']);
          Go.back();
        } else if (response['data'] == 'newPassword') {
          newPasswordError.onUpdateData(response['message']);
        } else if (response['data'] == 'oldPassword') {
          oldPasswordError.onUpdateData(response['message']);
        } else {
          showSnackBar(response['message'], textColor: ColorManager.error);
        }
      } else {
        await Future.delayed(const Duration(seconds: 2));
        Go.back();
        showSnackBar("check_internet".tr(), textColor: ColorManager.error);
      }
    }
  }
}
