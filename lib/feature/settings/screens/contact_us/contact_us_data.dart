part of 'contact_us_imports.dart';

class ContactUsData {
  ContactUsData() {
    nameController.text = Go.navigatorKey.currentContext!.user.userName;
    emailController.text = Go.navigatorKey.currentContext!.user.email;
    phoneController.text = Go.navigatorKey.currentContext!.user.phone;
  }
  final formKey = GlobalKey<FormState>();
  final sendKey = GlobalKey<CustomButtonState>();
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final messageController = TextEditingController();

  Future<void> sendMessage(BuildContext context) async {
    sendKey.currentState?.animateForward();
    if (formKey.currentState!.validate()) {
      if (await NetworkInfoImpl().isConnected) {
        if (!context.mounted) return;
        final result = await SettingsRepository(context).contactUs(
          userName: nameController.text,
          phone: phoneController.text,
          email: emailController.text,
          message: messageController.text,
        );
        if (result != null) {
          showSnackBar(result);
          Go.back();
        }
      } else {
        await Future.delayed(const Duration(seconds: 2));

        showSnackBar("check_internet".tr(), textColor: ColorManager.error);
      }
    }
    sendKey.currentState?.animateReverse();
  }

  Future<List<SocialModel>> getSocialMediaContacts() async {
    final data = await SettingsRepository(Go.navigatorKey.currentContext!).getSocialMediaContacts();
    return data ?? [];
  }
}
