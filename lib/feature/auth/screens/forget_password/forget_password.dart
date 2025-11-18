part of 'forget_password_imports.dart';

class ForgetPassword extends StatelessWidget {
  const ForgetPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return DataProvider(
      create: () => ForgetPasswordData(),
      child: const ForgetPasswordView(),
    );
  }
}

class ForgetPasswordView extends StatelessWidget {
  const ForgetPasswordView({super.key});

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
                    "reset_pass_hint".tr(context: context),
                    style: TextStyleManager.captionStyle,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 31.h),
                  const BuildFormInputs(),
                  const BuildButton(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
