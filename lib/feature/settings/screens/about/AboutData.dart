// ignore_for_file: file_names

part of 'AboutImports.dart';

mixin AboutData {
  GlobalKey<ScaffoldState> scaffold = GlobalKey<ScaffoldState>();

  GenericBloc<String> aboutCubit = GenericBloc("");

  void fetchData(BuildContext context) async {
    aboutCubit.onLoading();
    if (await NetworkInfoImpl().isConnected) {
      if (!context.mounted) return;
      final data = await SettingsHttpMethods(context).aboutApp();
      if (data != null) {
        aboutCubit.onUpdateData(data);
      } else {
        aboutCubit.onFailedResponse(error: "exception".tr());
      }
    } else {
      await Future.delayed(const Duration(seconds: 2));
      aboutCubit.onNetworkExeption(error: "check_internet".tr());
    }
  }
}
