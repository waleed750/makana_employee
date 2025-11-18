part of 'login_widgets_imports.dart';

class BuildLoginButton extends StatelessWidget {
  const BuildLoginButton({super.key});

  @override
  Widget build(BuildContext context) {
    final loginData = context.readData<LoginData>();
    return LoadingButton(
      btnKey: loginData.btnKey,
      title: "login".tr(context: context),
      onTap: () => loginData.userLogin(context),
      backgroundColor: ColorManager.white,
      height: 56.h,
      textColor: ColorManager.black,
      borderColor: ColorManager.secondary,
      margin: const EdgeInsets.symmetric(vertical: 10),
    );
  }
}
