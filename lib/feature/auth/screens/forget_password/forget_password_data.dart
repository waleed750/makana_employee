part of 'forget_password_imports.dart';

class ForgetPasswordData {
  final GlobalKey<ScaffoldState> scaffold = GlobalKey<ScaffoldState>();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final GlobalKey<CustomButtonState> btnKey = GlobalKey<CustomButtonState>();
  final TextEditingController phone = TextEditingController();

  void onForgetPassword(BuildContext context) async {
    if (formKey.currentState!.validate()) {
      btnKey.currentState!.animateForward();
      final userId = await AuthRepository(context).forgetPassword(phone.text);
      btnKey.currentState!.animateReverse();
      if (userId != null && userId.isNotEmpty) {
        showSimpleToast(msg: 'otp_sent'.tr());
        Go.toNamed(NamedRoutes.otp, arguments: {'userId': userId, 'phoneNumber': phone.text});
      }
    }
  }
}
