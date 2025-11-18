part of 'privacy_imports.dart';

class PrivacyData {
  PrivacyData(this.context) {
    getPrivacyPolicy();
  }

  final BuildContext context;

  final GenericBloc<String?> privacyPolicy = GenericBloc<String?>(null);

  void getPrivacyPolicy() async {
    privacyPolicy.onLoading();
    if (await NetworkInfoImpl().isConnected) {
      if (!context.mounted) return;
      final privacyPolicyData = await SettingsRepository(context).privacyPolicy();
      if (privacyPolicyData == null) {
        // privacyPolicy.onFailedResponse(error: "Privacy Policy should be here!");
        privacyPolicy.onFailedResponse(error: "exception".tr());
      } else {
        privacyPolicy.onUpdateData(privacyPolicyData);
      }
    } else {
      await Future.delayed(const Duration(seconds: 2));
      privacyPolicy.onNetworkExeption(error: "check_internet".tr());
    }
  }
}
