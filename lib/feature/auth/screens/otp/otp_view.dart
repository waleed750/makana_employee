part of 'otp_imports.dart';

class Otp extends StatelessWidget {
  const Otp(this.userId, {super.key, required this.phoneNumber});

  final String userId;
  final String phoneNumber;

  @override
  Widget build(BuildContext context) {
    return DataProvider(
      create: () => OtpData(
        userId: userId,
        context: context,
        phoneNumber: phoneNumber,
      )..startTimer(),
      child: const OtpView(),
    );
  }
}

class OtpView extends StatelessWidget {
  const OtpView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          const BuildSliverAppbar(),
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: AppPadding.pW32, vertical: AppPadding.pH12),
            sliver: SliverList(
              delegate: SliverChildListDelegate(
                [
                  Text(
                    "reset_password".tr(context: context),
                    style: TextStyleManager.titleBoldStyle,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: AppSize.sH5),
                  Text(
                    "enter_code_hint".tr(context: context),
                    style: TextStyleManager.captionStyle,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 31.h),
                  const BuildCodeInputs(),
                  const BuildProceedButton(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
