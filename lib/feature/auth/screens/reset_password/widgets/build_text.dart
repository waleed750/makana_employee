part of 'reset_password_widgets_imports.dart';

class BuildText extends StatelessWidget {
  const BuildText({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
        margin: const EdgeInsets.only(bottom: 20, right: 50, left: 50),
        child: Column(
          children: [
            Text(
              "resetPass".tr(),
              style: TextStyleManager.titlesStyle.copyWith(
                fontSize: 16,
                color: ColorManager.primary,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 15.h),
            Text(
              "EnterNewPassword".tr(),
              style: TextStyleManager.titlesStyle.copyWith(
                fontSize: 12,
                color: ColorManager.black,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ));
  }
}
