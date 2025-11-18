part of 'forget_password_widgets_imports.dart';

class BuildButton extends StatelessWidget {
  const BuildButton({super.key});

  @override
  Widget build(BuildContext context) {
    final forgetPasswordData = context.readData<ForgetPasswordData>();
    return LoadingButton(
      btnKey: forgetPasswordData.btnKey,
      title: "proceed".tr(),
      onTap: () => forgetPasswordData.onForgetPassword(context),
      backgroundColor: ColorManager.white,
      borderColor: ColorManager.secondary,
      height: 56.h,
      textColor: ColorManager.black,
      margin: EdgeInsets.symmetric(vertical: 20.h),
    );
  }
}
