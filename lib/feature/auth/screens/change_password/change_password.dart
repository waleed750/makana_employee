part of 'change_password_imports.dart';

class ChangePassword extends StatelessWidget {
  const ChangePassword({super.key});

  @override
  Widget build(BuildContext context) {
    return DataProvider(
      create: () => ChangePasswordData(),
      child: const ChangePasswordView(),
    );
  }
}

class ChangePasswordView extends StatelessWidget {
  const ChangePasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    final changePasswordData = context.readData<ChangePasswordData>();
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: AppPadding.pW16).copyWith(
        bottom: MediaQuery.of(context).viewInsets.bottom + AppPadding.pH16,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const BuildChangePassHeader(),
          SizedBox(height: AppSize.sH40),
          BuildChangeForm(changePasswordData: changePasswordData),
          SizedBox(height: AppSize.sH20),
          BuildSaveButton(changePasswordData: changePasswordData),
        ],
      ),
    );
  }
}
