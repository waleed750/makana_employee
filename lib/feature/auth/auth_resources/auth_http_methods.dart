// ignore_for_file: use_build_context_synchronously, file_names, sdk_version_since

part of '../../auth/auth_resources/auth_repo_imports.dart';

class AuthHttpMethods {
  final BuildContext context;

  FirebaseMessaging messaging = FirebaseMessaging.instance;

  AuthHttpMethods(this.context);

  Future<bool> userLogin(String phone, String pass) async {
    String? deviceId = await messaging.getToken();
    Map<String, dynamic> body = {
      "phone": phone,
      "password": pass,
      "lang": context.lang,
      "type": 4,
      "projectName": 'Makana Stylist',
      "deviceId": deviceId,
      "deviceType": Platform.isIOS ? "iOS" : "Android",
    };
    body.removeWhere((key, value) => value == null);
    try {
      var data = await GenericHttp<dynamic>(context).callApi(
        name: ApiNames.login,
        jsonBody: body,
        returnType: ReturnType.Type,
        methodType: MethodType.Post,
        returnDataFun: (data) => HandleData.instance.handlePostData(data, context),
      );

      return LoginData().manipulateLoginData(context, data, deviceId ?? "");
    } catch (e) {
      log(e.toString());
      return false;
    }
  }

  Future<bool> resendCode(String phone) async {
    final data = await GenericHttp<dynamic>(context).callApi(
      name: ApiNames.resendCode,
      jsonBody: {"phone": phone, "lang": context.lang},
      returnType: ReturnType.Type,
      methodType: MethodType.Post,
      returnDataFun: (data) => HandleData.instance.handlePostData(data, context),
    );
    return data != null;
  }

  Future<String?> checkCode(String userId, String code) async {
    final data = await GenericHttp<dynamic>(context).callApi(
      name: ApiNames.checkCode,
      returnType: ReturnType.Type,
      methodType: MethodType.Post,
      jsonBody: {"UserId": userId, "code": code, "lang": context.lang},
      returnDataFun: (data) => HandleData.instance.handlePostData(data, context),
    );
    return data?['data'];
  }

  Future<Map<String, dynamic>> updatePassword(String password, String oldPassword) async {
    Map<String, dynamic> body = {
      "oldPassword": oldPassword,
      "newPassword": password,
      "lang": context.lang,
      "userId": context.user.id,
    };
    return await GenericHttp<dynamic>(context).callApi(
      name: ApiNames.updatePassword,
      jsonBody: body,
      returnType: ReturnType.Type,
      methodType: MethodType.Post,
    );
  }

  Future<String?> forgetPassword(String phone) async {
    Map<String, dynamic> body = {
      "phone": phone,
      "type": context.user.typeUser,
      "lang": context.lang,
    };
    dynamic result = await GenericHttp<dynamic>(context).callApi(
      name: ApiNames.forgetPassword,
      returnType: ReturnType.Type,
      jsonBody: body,
      methodType: MethodType.Post,
      returnDataFun: (data) => HandleData.instance.handlePostData(data, context, fullData: false),
    );
    return result?['userId'];
  }

  Future<String?> resetUserPassword(String userId, String pass) async {
    Map<String, dynamic> body = {"userId": userId, "newPassword": pass};
    dynamic result = await GenericHttp<dynamic>(context).callApi(
      name: ApiNames.resetPassword,
      returnType: ReturnType.Type,
      jsonBody: body,
      methodType: MethodType.Post,
      returnDataFun: (data) => HandleData.instance.handlePostData(data, context),
    );
    return result?['message'];
  }

  Future<bool> logOut() async {
    String? deviceId = await messaging.getToken();
    CustomLoading.showLoadingDialog();
    final data = await GenericHttp<bool>(context).callApi(
      name: ApiNames.logout,
      query: {"lang": context.lang, "deviceId": deviceId},
      returnType: ReturnType.Type,
      methodType: MethodType.Delete,
      returnDataFun: (data) => HandleData.instance.handlePostData(data, context),
    );
    if (data != null) {
      CustomLoading.dismissLoading();
      Utils.clearSavedData();
      GlobalState.instance.set("token", "");
      Go.offAllNamed(NamedRoutes.login);
      return true;
    }
    return false;
  }
}
