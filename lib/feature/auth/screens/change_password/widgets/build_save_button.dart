part of 'change_pass_widgets_imports.dart';

class BuildSaveButton extends StatelessWidget {
  final ChangePasswordData changePasswordData;
  const BuildSaveButton({super.key, required this.changePasswordData});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: LoadingButton(
        btnKey: changePasswordData.btnKey,
        title: "proceed".tr(),
        backgroundColor: ColorManager.white,
        borderColor: ColorManager.secondary,
        margin: EdgeInsets.zero,
        onTap: () => changePasswordData.setChangePassword(context),
      ),
    );
  }
}
