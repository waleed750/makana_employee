part of 'reset_password_widgets_imports.dart';

class BuildFormInputs extends StatelessWidget {
  const BuildFormInputs({super.key});

  @override
  Widget build(BuildContext context) {
    final resetPasswordData = context.readData<ResetPasswordData>();
    return Form(
      key: resetPasswordData.formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "new_pass".tr(),
            style: TextStyleManager.primaryStyle.copyWith(
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: AppSize.sH10),
          CustomTextField(
            fieldTypes: FieldTypes.password,
            hint: "password_hint".tr(),
            controller: resetPasswordData.newPassword,
            action: TextInputAction.next,
            type: TextInputType.visiblePassword,
            validate: (value) => value!.validatePassword(context),
          ),
          SizedBox(height: AppSize.sH20),
          Text(
            "new_pass_conf".tr(),
            style: TextStyleManager.primaryStyle.copyWith(
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: AppSize.sH10),
          CustomTextField(
            fieldTypes: FieldTypes.password,
            hint: "password_hint".tr(),
            controller: resetPasswordData.confirmNewPassword,
            action: TextInputAction.done,
            type: TextInputType.visiblePassword,
            validate: (value) => value!.validatePasswordConfirm(context, pass: resetPasswordData.newPassword.text),
          ),
        ],
      ),
    );
  }
}
