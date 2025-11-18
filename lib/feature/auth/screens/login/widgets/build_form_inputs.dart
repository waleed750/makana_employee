part of 'login_widgets_imports.dart';

class BuildFormInputs extends StatelessWidget {
  const BuildFormInputs({super.key});

  @override
  Widget build(BuildContext context) {
    final loginData = context.readData<LoginData>();
    return Form(
      key: loginData.formKey,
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
          SizedBox(height: 9.h),
          CustomTextField(
            fieldTypes: FieldTypes.normal,
            hint: "phone_hint".tr(context: context),
            controller: loginData.phone,
            margin: EdgeInsets.zero,
            action: TextInputAction.next,
            type: TextInputType.phone,
            validate: (value) => value!.validatePhone(context),
          ),
          SizedBox(height: 19.h),
          Text(
            "password".tr(context: context),
            style: TextStyleManager.primaryStyle.copyWith(
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
          SizedBox(height: 9.h),
          BlocBuilder<GenericBloc<bool>, GenericState<bool>>(
            bloc: loginData.passwordBloc,
            builder: (context, state) {
              return CustomTextField(
                fieldTypes: state.data ? FieldTypes.password : FieldTypes.normal,
                hint: "password_hint".tr(context: context),
                margin: EdgeInsets.zero,
                controller: loginData.password,
                validate: (value) => value!.validatePassword(context),
                type: TextInputType.visiblePassword,
                action: TextInputAction.done,
                suffixIcon: IconButton(
                  icon: Icon(
                    state.data ? Icons.visibility : Icons.visibility_off,
                    size: 20.sp,
                    color: Colors.grey,
                  ),
                  onPressed: () => loginData.passwordBloc.onUpdateData(!state.data),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
