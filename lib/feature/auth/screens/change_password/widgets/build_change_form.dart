part of 'change_pass_widgets_imports.dart';

class BuildChangeForm extends StatelessWidget {
  final ChangePasswordData changePasswordData;
  const BuildChangeForm({super.key, required this.changePasswordData});

  @override
  Widget build(BuildContext context) {
    return Form(
      key: changePasswordData.formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "old_password".tr(),
            style: TextStyleManager.primaryStyle.copyWith(
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
          BlocBuilder<GenericBloc<bool>, GenericState<bool>>(
            bloc: changePasswordData.showCurrentPassBloc,
            builder: (context, state) {
              return BlocBuilder<GenericBloc<String?>, GenericState<String?>>(
                bloc: changePasswordData.oldPasswordError,
                builder: (context, errorState) {
                  return CustomTextField(
                    fillColor: Colors.transparent,
                    fieldTypes: state.data ? FieldTypes.password : FieldTypes.normal,
                    controller: changePasswordData.oldPassword,
                    hint: 'password_hint'.tr(),
                    errorText: errorState.data,
                    onChange: (_) => changePasswordData.oldPasswordError.onUpdateToInitState(null),
                    margin: EdgeInsets.symmetric(vertical: AppSize.sH10),
                    type: TextInputType.visiblePassword,
                    validate: (value) => value!.validatePassword(context),
                    action: TextInputAction.next,
                    suffixIcon: InkWell(
                      onTap: () => changePasswordData.showCurrentPassBloc.onUpdateData(!state.data),
                      child: Icon(
                        state.data ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                        size: 20,
                      ),
                    ),
                  );
                },
              );
            },
          ),
          Text(
            "new_pass".tr(),
            style: TextStyleManager.primaryStyle.copyWith(
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
          BlocBuilder<GenericBloc<bool>, GenericState<bool>>(
            bloc: changePasswordData.showNewPassBloc,
            builder: (context, state) {
              return BlocBuilder<GenericBloc<String?>, GenericState<String?>>(
                bloc: changePasswordData.newPasswordError,
                builder: (context, errorState) {
                  return CustomTextField(
                    fillColor: Colors.transparent,
                    fieldTypes: state.data ? FieldTypes.password : FieldTypes.normal,
                    controller: changePasswordData.newPassword,
                    errorText: errorState.data,
                    hint: 'password_hint'.tr(),
                    onChange: (_) => changePasswordData.newPasswordError.onUpdateToInitState(null),
                    margin: EdgeInsets.symmetric(vertical: AppSize.sH10),
                    type: TextInputType.visiblePassword,
                    validate: (value) => value!.validatePassword(context),
                    action: TextInputAction.next,
                    suffixIcon: InkWell(
                      onTap: () => changePasswordData.showNewPassBloc.onUpdateData(!state.data),
                      child: Icon(
                        state.data ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                        size: 20,
                      ),
                    ),
                  );
                },
              );
            },
          ),
          Text(
            "new_pass_conf".tr(),
            style: TextStyleManager.primaryStyle.copyWith(
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
          BlocBuilder<GenericBloc<bool>, GenericState<bool>>(
            bloc: changePasswordData.showConfirmNewPassBloc,
            builder: (context, state) {
              return CustomTextField(
                contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 10),
                fillColor: Colors.transparent,
                hint: 'password_hint'.tr(),
                fieldTypes: state.data ? FieldTypes.password : FieldTypes.normal,
                controller: changePasswordData.confirmNewPassword,
                margin: EdgeInsets.symmetric(vertical: AppSize.sH10),
                type: TextInputType.visiblePassword,
                validate: (value) => value!.validatePasswordConfirm(context, pass: changePasswordData.newPassword.text),
                action: TextInputAction.next,
                suffixIcon: InkWell(
                  onTap: () => changePasswordData.showConfirmNewPassBloc.onUpdateData(!state.data),
                  child: Icon(
                    state.data ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                    size: 20,
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
