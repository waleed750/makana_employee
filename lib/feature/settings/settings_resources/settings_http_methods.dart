// ignore_for_file: sdk_version_since

part of '../../settings/settings_resources/settings_repo_imports.dart';

class SettingsHttpMethods {
  final BuildContext context;

  SettingsHttpMethods(this.context);

  Future<String?> aboutApp() async {
    return await GenericHttp<String>(context).callApi(
      name: ApiNames.aboutApp,
      returnType: ReturnType.Type,
      query: {"lang": context.lang},
      returnDataFun: (data) => data == null ? null : HandleData.instance.handleGetData(data, context),
      methodType: MethodType.Get,
    );
  }

  Future<String?> contactUs({
    required String userName,
    required String phone,
    required String email,
    required String message,
  }) async {
    final body = {
      "user_Name": userName,
      "phoneNumber": phone,
      "email": email,
      "message": message,
      "lang": context.lang,
    };
    return await GenericHttp<String?>(context).callApi(
      name: ApiNames.contactUs,
      returnType: ReturnType.Type,
      jsonBody: body,
      returnDataFun: (data) => HandleData.instance.handlePostData(data, context)?['message'],
      methodType: MethodType.Post,
    );
  }

  Future<String?> addComplaint({
    required int type,
    required String message,
  }) async {
    final body = {
      "type": type,
      "message": message,
      "lang": context.lang,
    };
    return await GenericHttp<String?>(context).callApi(
      name: ApiNames.addComplaint,
      returnType: ReturnType.Type,
      jsonBody: body,
      returnDataFun: (data) => HandleData.instance.handlePostData(data, context)?['message'],
      methodType: MethodType.Post,
    );
  }

  Future<String?> terms() async {
    var result = await GenericHttp<String>(context).callApi(
      name: ApiNames.terms,
      query: {"lang": context.lang},
      returnType: ReturnType.Type,
      methodType: MethodType.Get,
      returnDataFun: (data) => data == null ? null : HandleData.instance.handleGetData(data, context),
    );
    return result;
  }

  Future<String?> privacyPolicy() async {
    try {
      var result = await GenericHttp<String>(context).callApi(
        name: ApiNames.privacyPolicy,
        query: {"lang": context.lang},
        returnType: ReturnType.Type,
        methodType: MethodType.Get,
        returnDataFun: (data) => data == null ? null : HandleData.instance.handleGetData(data, context),
      );
      return result;
    } catch (e) {
      return null;
    }
  }

  Future<UserModel?> getUserData() async {
    var result = await GenericHttp<UserModel>(context).callApi(
      name: ApiNames.getProfile,
      query: {"lang": context.lang},
      returnType: ReturnType.Model,
      methodType: MethodType.Get,
      returnDataFun: (data) => data['data'],
      toJsonFunc: (json) {
        if (json == null) return null;
        return UserModel.fromJson(json);
      },
    );
    return result;
  }

  Future<bool> updateUserProfile(ProfileDto model) async {
    Map<String, dynamic> body = model.toJson();
    body.updateAll((key, value) => value ?? "");
    body['lang'] = context.lang;
    var result = await GenericHttp<dynamic>(context).callApi(
      name: ApiNames.updateProfile,
      jsonBody: body,
      returnType: ReturnType.Type,
      methodType: MethodType.Put,
      returnDataFun: (data) {
        if (data == null) return null;
        showSnackBar(data['message']);
        return data;
      },
    );

    return ProfileData().manipulateUpdateProfileData(result);
  }

  Future<List<ShiftModel>?> getSalonShifts(int salonId) async {
    var result = await GenericHttp<dynamic>(context).callApi(
      name: ApiNames.salonShifts,
      query: {"salonId": salonId},
      returnType: ReturnType.Type,
      methodType: MethodType.Get,
      returnDataFun: (data) {
        if (data == null) return null;
        return List<ShiftModel>.from((data?['data'] ?? []).map((x) => ShiftModel.fromMap(x)));
      },
    );
    return result;
  }

  Future<List<SocialModel>?> getSocialContacts() async {
    var result = await GenericHttp<dynamic>(context).callApi(
      name: ApiNames.getSocialMedia,
      query: {"lang": context.lang},
      returnType: ReturnType.Type,
      methodType: MethodType.Get,
      returnDataFun: (data) {
        if (data == null) return null;
        return List<SocialModel>.from((data?['data'] ?? []).map((x) => SocialModel.fromJson(x)));
      },
    );
    return result;
  }

  Future<String?> updateSalonShifts(Map<String, dynamic> shifts) async {
    shifts['lang'] = context.lang;
    var result = await GenericHttp<dynamic>(context).callApi(
      name: ApiNames.updateSalonShifts,
      jsonBody: shifts,
      returnType: ReturnType.Type,
      jsonBodyType: JsonBodyType.Json, // Works only with Post method
      methodType: MethodType.Post,

      returnDataFun: (data) {
        if (data == null) return null;
        return data['message'];
      },
    );
    return result;
  }

  Future<bool> changeLang() async {
    var lang = context.read<LangCubit>().state.locale.languageCode;
    var result = await GenericHttp<dynamic>(context).callApi(
      name: ApiNames.changeLang,
      jsonBody: {"lang": lang},
      returnType: ReturnType.Type,
      methodType: MethodType.Patch,
      returnDataFun: (data) => HandleData.instance.handlePostData(data, context),
    );

    return result != null;
  }

  Future<bool> toggleNotifications(bool isAllowed) async {
    var result = await GenericHttp<dynamic>(context).callApi(
      name: ApiNames.toggleNotifications,
      jsonBodyType: JsonBodyType.FormData,
      jsonBody: {"lang": context.lang, "notify": isAllowed},
      returnType: ReturnType.Type,
      methodType: MethodType.Patch,
      returnDataFun: (data) => bool.tryParse(data?['data'].toLowerCase()) ?? false,
    );

    return result != null;
  }

  Future<bool> checkPassword(String oldPassword) async {
    var result = await GenericHttp<dynamic>(context).callApi(
      name: ApiNames.checkPassword,
      jsonBody: {"password": oldPassword, "lang": context.lang},
      returnType: ReturnType.Type,
      methodType: MethodType.Post,
      returnDataFun: (data) => data?['data'] == null ? false : bool.tryParse(data['data'].toLowerCase()),
    );

    return result;
  }

  Future<bool> sendCode(String newPhone) async {
    var result = await GenericHttp<dynamic>(context).callApi(
      name: ApiNames.sendCode,
      jsonBody: {"newPhone": newPhone, "lang": context.lang},
      returnType: ReturnType.Type,
      methodType: MethodType.Post,
      returnDataFun: (data) => data?['data'] == null ? false : bool.tryParse(data['data'].toLowerCase()),
    );

    return result;
  }

  Future<UserModel?> updatePhone(String newPhone, String code) async {
    return await GenericHttp<dynamic>(context).callApi(
      name: ApiNames.updatePhone,
      jsonBody: {"newPhone": newPhone, "code": code, "lang": context.lang},
      returnType: ReturnType.Model,
      methodType: MethodType.Put,
      returnDataFun: (data) {
        if (data?['data'] == null) return null;
        showSnackBar(data['message']);
        return data['data'];
      },
      toJsonFunc: (json) => json == null ? null : UserModel.fromJson(json),
    );
  }
}
