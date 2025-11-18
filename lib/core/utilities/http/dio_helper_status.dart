// ignore_for_file: avoid_function_literals_in_foreach_calls

part of 'dio_imports.dart';

class DioHelper {
  late Dio _dio;
  BuildContext context;

  DioHelper({required this.context}) {
    _dio = Dio(
      BaseOptions(
        baseUrl: ApiNames.baseUrl,
        contentType: "application/json",
      ),
    )..interceptors.add(
        LogInterceptor(
          responseBody: true,
          requestHeader: true,
          requestBody: true,
          logPrint: (data) => log(data.toString()),
        ),
      );
  }

  Future<dynamic> get({required String url, Map<String, dynamic>? query}) async {
    _dio.options.headers = await _getHeader();
    return _handleDioRequest(_dio.get(url, queryParameters: query));
  }

  Future<dynamic> post({
    required String url,
    required Map<String, dynamic> body,
    required JsonBodyType jsonBodyType,
    Map<String, dynamic>? query,
  }) async {
    _printRequestBody(body);
    FormData formData = FormData.fromMap(body);
    body.forEach((key, value) async {
      if ((value) is File) {
        MapEntry<String, MultipartFile> pic = MapEntry(
          key,
          MultipartFile.fromFileSync(value.path, filename: value.path.split("/").last),
        );
        //add multipart to request
        formData.files.add(pic);
      } else if ((value) is List<File>) {
        List<MapEntry<String, MultipartFile>> files = [];
        value.forEach((element) async {
          MapEntry<String, MultipartFile> pic = MapEntry(
              key,
              MultipartFile.fromFileSync(
                element.path,
                filename: element.path.split("/").last,
              ));
          files.add(pic);
        });
        formData.files.addAll(files);
      }
    });
    _dio.options.headers = await _getHeader();
    //create multipart request for POST or PATCH method

    return _handleDioRequest(_dio.post(url, data: jsonBodyType == JsonBodyType.FormData ? formData : body, queryParameters: query));
  }

  Future<dynamic> put({required String url, required Map<String, dynamic> body, Map<String, dynamic>? query}) async {
    _printRequestBody(body);
    FormData formData = FormData.fromMap(body);
    body.forEach((key, value) async {
      if ((value) is File) {
        //create multipart using filepath, string or bytes
        MapEntry<String, MultipartFile> pic = MapEntry(
          key,
          MultipartFile.fromFileSync(value.path, filename: value.path.split("/").last),
        );
        //add multipart to request
        formData.files.add(pic);
      } else if ((value) is List<File>) {
        List<MapEntry<String, MultipartFile>> files = [];
        value.forEach((element) async {
          MapEntry<String, MultipartFile> pic = MapEntry(
              key,
              MultipartFile.fromFileSync(
                element.path,
                filename: element.path.split("/").last,
              ));
          files.add(pic);
        });
        formData.files.addAll(files);
      }
    });

    _dio.options.headers = await _getHeader();
    //create multipart request for POST or PATCH method

    return _handleDioRequest(_dio.put(url, data: formData, queryParameters: query));
  }

  Future<dynamic> patch(
      {required String url, required Map<String, dynamic> body, JsonBodyType bodyType = JsonBodyType.Json, Map<String, dynamic>? query}) async {
    _printRequestBody(body);
    _dio.options.headers = await _getHeader();
    try {
      var response = await _dio.patch(url, data: bodyType == JsonBodyType.Json ? body : FormData.fromMap(body), queryParameters: query);
      log("response ${response.statusCode}");
      if (response.statusCode == 200 || response.statusCode == 201) {
        return response.data;
      } else {
        showErrorMessage(response);
      }
    } on DioException catch (e) {
      showErrorMessage(e.response);
    }

    return null;
  }

  Future<dynamic> delete({required String url, required Map<String, dynamic> body, Map<String, dynamic>? query}) async {
    _printRequestBody(body);
    _dio.options.headers = await _getHeader();
    try {
      var response = await _dio.delete(url, data: body, queryParameters: query);
      log("body response ${response.statusCode}");
      if (response.statusCode == 200 || response.statusCode == 201) {
        return response.data;
      } else {
        showErrorMessage(response);
      }
    } on DioException catch (e) {
      showErrorMessage(e.response);
    }

    return null;
  }

  Future<dynamic> uploadChatFile(String url, Map<String, dynamic> body, {bool showLoader = true}) async {
    _printRequestBody(body);
    FormData formData = FormData.fromMap(body);
    body.forEach((key, value) async {
      if ((value) is File) {
        //create multipart using filepath, string or bytes
        MapEntry<String, MultipartFile> pic = MapEntry(
          key,
          MultipartFile.fromFileSync(value.path, filename: value.path.split("/").last),
        );
        //add multipart to request
        formData.files.add(pic);
      } else if ((value) is List<File>) {
        List<MapEntry<String, MultipartFile>> files = [];
        value.forEach((element) async {
          MapEntry<String, MultipartFile> pic = MapEntry(
              key,
              MultipartFile.fromFileSync(
                element.path,
                filename: element.path.split("/").last,
              ));
          files.add(pic);
        });
        formData.files.addAll(files);
      } else {
        // requestData.addAll({"$key":"$value"});
      }
    });

    _dio.options.headers = await _getHeader();
    //create multipart request for POST or PATCH method

    return await _handleDioRequest(_dio.post(url, data: formData));
  }

  Future<Map<String, dynamic>?> _handleDioRequest(Future<Response<dynamic>> request) async {
    try {
      var response = await request;
      log("response ${response.statusCode}");
      if (response.statusCode == 200 || response.statusCode == 201) {
        return response.data;
      } else {
        showErrorMessage(response);
        return response.data;
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        if (!context.mounted) return null;
        Utils.unAuthFunc(context);
        return null;
      } else {
        showErrorMessage(e.response);
        return e.response?.data;
      }
    }
  }

  void _printRequestBody(Map<String, dynamic>? body) {
    log("-------------------------------------------------------------------");
    log("$body");
    log("-------------------------------------------------------------------");
  }

  showErrorMessage(Response? response) {
    if (response == null) {
      showSnackBar(tr(context, "exception"), backgroundColor: Colors.redAccent);
    } else {
      log("failed response ${response.statusCode}");
      log("failed response ${response.data}");
      var data = response.data;
      if (data.runtimeType == String) data = json.decode(response.data);
      switch (response.statusCode) {
        case 500:
          showSnackBar(data["message"].toString());
          break;
        case 422:
          showSnackBar(data["message"].toString());
          break;
        case 400:
          if (data["validationErrors"] != null) {
            Map<String, dynamic> errors = data["validationErrors"];
            log("response errors $errors");
            errors.forEach((key, value) {
              List<String> lst = List<String>.from(value);
              lst.forEach((e) => showSnackBar(e));
            });
          } else {
            showSnackBar(data["message"].toString());
          }
          break;
        case 401:
          showSnackBar(data["message"].toString());
          break;
        case 403:
          Utils.unAuthFunc(context);
          break;
      }
    }
  }

  phpHandleError(dynamic data) {
    if (data['key'] == 'fail') {
      CustomLoading.dismissLoading();
      return showSnackBar(data['msg']);
    } else if (data['key'] == 'exception') {
      CustomLoading.dismissLoading();
      return showSnackBar(tr(context, "errorOccure"));
    } else if (data['key'] == 'blocked') {
      CustomLoading.dismissLoading();
      Utils.unAuthFunc(context);
      return showSnackBar(data['msg']);
    } else if (data['key'] == 'unauthenticated') {
      Utils.unAuthFunc(context);
      return showSnackBar(data['msg']);
    } else {
      return data;
    }
  }

  _getHeader() async {
    String? lang;
    if (context.mounted) lang = context.read<LangCubit>().state.locale.languageCode;
    String? token = GlobalState.instance.get("token");
    return {
      'lang': lang ?? 'ar',
      'Accept': 'application/json',
      if (token != null && token.isNotEmpty) 'Authorization': 'Bearer $token',
    };
  }
}
