part of 'terms_imports.dart';

mixin TermsData {
  final GenericBloc<String> termsCubit = GenericBloc("");

  void fetchData(BuildContext context) async {
    termsCubit.onLoading();
    if (await NetworkInfoImpl().isConnected) {
      if (!context.mounted) return;
      final data = await SettingsHttpMethods(context).terms();
      if (data == null) {
        termsCubit.onFailedResponse(error: "exception".tr());
      } else {
        termsCubit.onUpdateData(data);
      }
    } else {
      await Future.delayed(const Duration(seconds: 2));
      termsCubit.onNetworkExeption(error: "check_internet".tr());
    }
  }
}
