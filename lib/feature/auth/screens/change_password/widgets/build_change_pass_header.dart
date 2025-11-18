part of 'change_pass_widgets_imports.dart';

class BuildChangePassHeader extends StatelessWidget {
  const BuildChangePassHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      "change_password".tr(),
      style: TextStyle(
        fontSize: AppSize.sW25,
        height: 23 / 24,
        fontFamily: FontManager.fontFamily,
        color: ColorManager.black,
        fontWeight: FontWeightManager.medium,
      ),
    );
  }
}
