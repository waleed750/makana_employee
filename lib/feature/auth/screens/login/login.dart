part of 'login_imports.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    return DataProvider(
      create: () => LoginData(),
      child: Scaffold(
        body: CustomScrollView(
          slivers: [
            const BuildSliverAppbar(),
            SliverPadding(
              padding: EdgeInsets.symmetric(horizontal: AppPadding.pW32, vertical: AppPadding.pH12),
              sliver: SliverList(
                delegate: SliverChildListDelegate(
                  [
                    Text(
                      "login".tr(context: context),
                      style: TextStyleManager.titleBoldStyle,
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: AppSize.sH5),
                    Text(
                      "login_hint".tr(context: context),
                      style: TextStyleManager.captionStyle,
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 31.h),
                    const BuildFormInputs(),
                    const BuildForgetText(),
                    SizedBox(height: 41.h),
                    const BuildLoginButton(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
