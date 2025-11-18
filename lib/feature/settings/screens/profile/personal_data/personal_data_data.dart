part of 'personal_data_imports.dart';

class PersonalData {
  GlobalKey<CustomButtonState> saveButtonKey = GlobalKey<CustomButtonState>();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  TextEditingController name = TextEditingController();
  FocusNode nameFocusNode = FocusNode();
  TextEditingController phone = TextEditingController();
  FocusNode phoneFocusNode = FocusNode();

  GenericBloc<File?> profileImageCubit = GenericBloc(null);
  GenericBloc<bool> isNameEditable = GenericBloc(false);
  GenericBloc<bool> isPhoneEditable = GenericBloc(false);

  void initScreen(BuildContext context) async {
    final oldUser = context.read<UserCubit>().state.model;
    name.text = oldUser.userName;
    phone.text = oldUser.phone;
    final userInfo = await getUserInfo(context);
    late UserModel user;
    if (userInfo != null && context.mounted) {
      final token = GlobalState.instance.get("token");
      Utils.saveUserData(userInfo.copyWith(token: token));
      Utils.setCurrentUserData(userInfo.copyWith(token: token), navigate: false);
      user = userInfo;
    } else {
      if (!context.mounted) return;
      user = context.read<UserCubit>().state.model;
    }
    name = TextEditingController(text: user.userName);
    phone = TextEditingController(text: user.phone);
  }

  Future<UserModel?> getUserInfo(BuildContext context) async {
    final user = await SettingsRepository(context).getUserData();
    return user;
  }

  Future<void> setImage() async {
    var image = await Utils.getImage();
    if (image != null) profileImageCubit.onUpdateData(image);
  }

  Future<void> saveUserChanges(BuildContext context) async {
    if (formKey.currentState!.validate()) {
      saveButtonKey.currentState?.animateForward();
      if (await NetworkInfoImpl().isConnected) {
        ProfileDto model = ProfileDto(image: profileImageCubit.state.data, name: name.text);
        if (!context.mounted) return;
        if (context.user.userName == model.name && profileImageCubit.state.data == null) {
          saveButtonKey.currentState?.animateReverse();
        } else {
          await SettingsRepository(context).updateUserProfile(model);
          saveButtonKey.currentState!.animateReverse();
        }
      } else {
        await Future.delayed(const Duration(seconds: 2));
        showSnackBar("check_internet".tr(), textColor: ColorManager.error);
        saveButtonKey.currentState!.animateReverse();
      }
    }
  }

  dispose() {
    phone.dispose();
    name.dispose();
    nameFocusNode.dispose();
    phoneFocusNode.dispose();
  }
}
