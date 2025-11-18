part of 'profile_imports.dart';

class ProfileData {
  GenericBloc<int> currentTabCubit = GenericBloc(0);

  List<Widget> sections = <Widget>[
    const PersonalDataSection(),
    const ShiftsSection(),
  ];

  void changeTab(int index) {
    currentTabCubit.onUpdateData(index);
  }

  Future<bool> manipulateUpdateProfileData(dynamic data) async {
    if (data["key"] == "success") {
      if (data["data"] != null) {
        UserModel user = UserModel.fromJson(data["data"]);
        user = user.copyWith(token: GlobalState.instance.get("token"));
        await Utils.saveUserData(user);
        Go.navigatorKey.currentContext?.read<UserCubit>().onUpdateUserData(user);
      }
      return true;
    } else {
      HandleData.instance.failure(data, Go.navigatorKey.currentContext!);
      return false;
    }
  }
}
