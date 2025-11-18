part of 'update_phone_steps_imports.dart';

class CheckPasswordStep extends StatelessWidget {
  const CheckPasswordStep({super.key});

  @override
  Widget build(BuildContext context) {
    final data = RepositoryProvider.of<UpdatePhoneData>(context);
    return Form(
      key: data.formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Text(
              "old_password_hint".tr(),
              style: TextStyle(
                fontSize: FontSize.s16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(height: AppSize.sH20),
          Text(
            'password'.tr(),
            style: TextStyle(
              fontSize: FontSize.s14,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: AppSize.sH10),
          CustomTextField(
            controller: data.passwordController,
            fieldTypes: FieldTypes.password,
            type: TextInputType.visiblePassword,
            action: TextInputAction.next,
            hint: "password_hint".tr(),
            validate: (value) => value!.validatePassword(context),
          ),
        ],
      ),
    );
  }
}
