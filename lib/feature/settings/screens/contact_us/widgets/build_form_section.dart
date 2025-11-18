part of 'contact_us_widgets_imports.dart';

class BuildFormSection extends StatelessWidget {
  const BuildFormSection({super.key});

  @override
  Widget build(BuildContext context) {
    final contactUsData = context.readData<ContactUsData>();
    return Container(
      padding: EdgeInsets.symmetric(horizontal: AppPadding.pW10, vertical: AppPadding.pH20),
      decoration: BoxDecoration(
        color: ColorManager.lightAppBarBG,
        borderRadius: BorderRadius.circular(AppSize.sW15),
      ),
      child: Form(
        key: contactUsData.formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "user_name".tr(context: context),
              style: TextStyleManager.primaryStyle.copyWith(
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
            CustomTextField(
              fieldTypes: FieldTypes.normal,
              hint: "username_hint".tr(context: context),
              controller: contactUsData.nameController,
              margin: EdgeInsets.symmetric(vertical: AppSize.sH10),
              action: TextInputAction.next,
              type: TextInputType.name,
              validate: (value) => value!.validateEmpty(context),
            ),
            Text(
              "mobile_no".tr(context: context),
              style: TextStyleManager.primaryStyle.copyWith(
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
            CustomTextField(
              fieldTypes: FieldTypes.normal,
              hint: "phone_hint".tr(context: context),
              controller: contactUsData.phoneController,
              margin: EdgeInsets.symmetric(vertical: AppSize.sH10),
              action: TextInputAction.next,
              type: TextInputType.phone,
              validate: (value) => value!.validatePhone(context),
            ),
            Text(
              "email".tr(context: context),
              style: TextStyleManager.primaryStyle.copyWith(
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
            CustomTextField(
              fieldTypes: FieldTypes.normal,
              hint: "email_hint".tr(context: context),
              margin: EdgeInsets.symmetric(vertical: AppSize.sH10),
              controller: contactUsData.emailController,
              validate: (value) => value!.validateEmail(context),
              type: TextInputType.emailAddress,
              action: TextInputAction.done,
            ),
            Text(
              "your_message".tr(context: context),
              style: TextStyleManager.primaryStyle.copyWith(
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
            CustomTextField(
              fieldTypes: FieldTypes.rich,
              hint: "message_hint".tr(context: context),
              minLines: 6,
              margin: EdgeInsets.symmetric(vertical: AppSize.sH10),
              controller: contactUsData.messageController,
              validate: (value) => value!.validateEmpty(context),
              type: TextInputType.multiline,
              action: TextInputAction.newline,
            ),
          ],
        ),
      ),
    );
  }
}
