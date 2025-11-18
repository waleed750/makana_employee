part of 'reset_password_imports.dart';

class ResetPasswordData {
  ResetPasswordData(this.userId);

  late String userId;
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final GlobalKey<CustomButtonState> btnKey = GlobalKey<CustomButtonState>();

  final TextEditingController newPassword = TextEditingController();
  final TextEditingController confirmNewPassword = TextEditingController();

  void onResetPassword(BuildContext context) async {
    if (formKey.currentState!.validate()) {
      btnKey.currentState!.animateForward();
      final message = await AuthRepository(context).resetUserPassword(userId, newPassword.text);
      btnKey.currentState!.animateReverse();
      if (message != null && message.isNotEmpty) {
        showSnackBar(message);
        Go.offAllNamed(NamedRoutes.login);
      }
    }
  }
}
