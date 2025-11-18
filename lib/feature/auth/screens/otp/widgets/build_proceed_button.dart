part of 'otp_widgets_imports.dart';

class BuildProceedButton extends StatelessWidget {
  const BuildProceedButton({super.key});

  @override
  Widget build(BuildContext context) {
    final otpData = context.readData<OtpData>();
    return LoadingButton(
      btnKey: otpData.btnKey,
      title: "proceed".tr(context: context),
      onTap: otpData.checkCode,
      backgroundColor: ColorManager.white,
      borderColor: ColorManager.secondary,
      height: 56.h,
      textColor: ColorManager.black,
      margin: EdgeInsets.symmetric(vertical: 20.h),
    );
  }
}
