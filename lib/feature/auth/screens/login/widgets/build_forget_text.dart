part of 'login_widgets_imports.dart';

class BuildForgetText extends StatelessWidget {
  const BuildForgetText({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        TextButton(
          onPressed: () => Go.toNamed(NamedRoutes.forgetPassword),
          style: TextButton.styleFrom(
            padding: EdgeInsets.zero,
          ),
          child: Text(
            "forgot_pass".tr(context: context),
            style: TextStyleManager.primaryStyle.copyWith(
              fontSize: 12,
              decoration: TextDecoration.none,
            ),
          ),
        ),
      ],
    );
  }
}
