part of 'reset_password_widgets_imports.dart';

class BuildButton extends StatelessWidget {
  const BuildButton({super.key});

  @override
  Widget build(BuildContext context) {
    final resetPasswordData = context.readData<ResetPasswordData>();
    return LoadingButton(
      btnKey: resetPasswordData.btnKey,
      title: "proceed".tr(),
      onTap: () => resetPasswordData.onResetPassword(context),
      backgroundColor: ColorManager.white,
      borderColor: ColorManager.secondary,
      textColor: ColorManager.black,
      height: 56.h,
    );
  }
}
