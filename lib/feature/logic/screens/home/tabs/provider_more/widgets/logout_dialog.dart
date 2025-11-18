part of 'provider_more_widgets_imports.dart';

class LogoutDialog extends StatelessWidget {
  const LogoutDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return DataProvider(
      create: () => ProviderMoreData(),
      child: Builder(
        builder: (context) {
          return AlertDialog(
            title: Text('logout'.tr(), textAlign: TextAlign.center),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('logout_hint'.tr()),
                SizedBox(height: AppSize.sH25),
                SpacedRowExt.withSpacing(
                  spacing: AppSize.sW16,
                  children: [
                    Expanded(
                      child: CustomElevatedButton(
                        title: 'logout'.tr(),
                        textColor: ColorManager.red,
                        onPressed: () async {
                          if (await NetworkInfoImpl().isConnected) {
                            if (!context.mounted) return;
                            Go.back();
                            await AuthHttpMethods(context).logOut();
                          } else {
                            showSnackBar('check_internet'.tr(), textColor: ColorManager.error);
                          }
                        },
                      ),
                    ),
                    Expanded(
                      child: CustomElevatedButton(
                        title: 'cancel'.tr(),
                        onPressed: () => Go.back(),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
