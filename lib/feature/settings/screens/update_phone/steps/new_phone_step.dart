part of 'update_phone_steps_imports.dart';

class NewPhoneStep extends StatelessWidget {
  const NewPhoneStep({super.key});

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
              "new_phone_hint".tr(),
              style: TextStyle(
                fontSize: FontSize.s16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(height: AppSize.sH20),
          Text(
            'mobile_no'.tr(),
            style: TextStyle(
              fontSize: FontSize.s14,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: AppSize.sH10),
          CustomTextField(
            controller: data.newPhoneController,
            fieldTypes: FieldTypes.normal,
            type: TextInputType.phone,
            action: TextInputAction.next,
            hint: "phone_hint".tr(),
            validate: (value) => value!.validatePhone(context),
          ),
        ],
      ),
    );
  }
}
