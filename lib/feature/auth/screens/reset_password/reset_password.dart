part of 'reset_password_imports.dart';

class ResetPassword extends StatelessWidget {
  final String userId;

  const ResetPassword({super.key, required this.userId});

  @override
  Widget build(BuildContext context) {
    return DataProvider(
      create: () => ResetPasswordData(userId),
      child: const ResetPasswordView(),
    );
  }
}

class ResetPasswordView extends StatelessWidget {
  const ResetPasswordView({super.key});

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
                    "new_pass_hint".tr(context: context),
                    style: TextStyleManager.captionStyle,
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 31.h),
                  const BuildFormInputs(),
                  SizedBox(height: AppSize.sH30),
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
