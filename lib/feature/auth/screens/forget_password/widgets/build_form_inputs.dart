part of 'forget_password_widgets_imports.dart';

class BuildFormInputs extends StatelessWidget {
  const BuildFormInputs({super.key});

  @override
  Widget build(BuildContext context) {
    final forgetPasswordData = context.readData<ForgetPasswordData>();
    return Form(
      key: forgetPasswordData.formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "mobile_no".tr(context: context),
            style: TextStyleManager.primaryStyle.copyWith(
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: AppSize.sH10),
          CustomTextField(
            fieldTypes: FieldTypes.normal,
            hint: "phone_hint".tr(context: context),
            controller: forgetPasswordData.phone,
            action: TextInputAction.done,
            type: TextInputType.phone,
            validate: (value) => value!.validatePhone(context),
          ),
        ],
      ),
    );
  }
}
