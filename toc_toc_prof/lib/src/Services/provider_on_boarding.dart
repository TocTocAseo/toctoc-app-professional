import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:toc_toc_prof/src/models/Response/response_user.dart';
import 'package:toc_toc_prof/src/models/data_menu.dart';
import 'package:toc_toc_prof/src/models/professional.dart';
import 'package:toc_toc_prof/src/utils/constants.dart';
import 'package:toc_toc_prof/src/utils/functions_utils.dart';
import 'package:toc_toc_prof/src/utils/preferences.dart';
import 'package:toc_toc_prof/src/utils/strings.dart';

class ProviderOnBoarding extends GetxController {
  final _prefs = Preferences();
  var isLoading = false.obs;
  var isViewPWD = false.obs;
  var professional = Professional().obs;
  var dataMenu =  getMenu().elementAt(0).obs;

  Future getAccessTokenApp() async {
    final response = await http
        .get(Uri.parse(Constants.urlBaseAPI + '/toc/generate-access-token'))
        .timeout(const Duration(seconds: 25))
        .catchError((value) {
      throw Strings.errorServeTimeOut;
    });
    Map<String, dynamic> decodeJson = json.decode(response.body);
    if (response.statusCode == 200) {
      if (decodeJson['code'] == 100) {
        var accessToken = decodeJson['data']['accessToken'];
        _prefs.tokenApp = accessToken;
      } else {
        throw decodeJson['message'];
      }
    } else {
      throw decodeJson['message'];
    }
  }

  Future loginApi(BuildContext context, String email, String password) async {
    isLoading.value = true;
    var mapEncrypt = encryptPwdIv(password);
    Map params = {
      "email": email,
      "password": mapEncrypt['encrypted'],
      "iv": mapEncrypt['iv'],
      "platform": platformDevice(),
      "type": 'lc',
      "pushToken": _prefs.tokenPush.toString(),
      "version": '1.0.0',
    };

    var header = {
      "Content-Type": "application/json".toString(),
      Constants.accessToken: _prefs.tokenApp.toString()
    };

    var body = jsonEncode(params);

    final response = await http
        .post(Uri.parse(Constants.urlBaseAPI + '/onboarding/login'),
            headers: header, body: body)
        .timeout(const Duration(seconds: 25))
        .catchError((value) {
      isLoading.value = false;
      throw Strings.errorServeTimeOut;
    });

    Map<String, dynamic> decodeJson = json.decode(response.body);
    if (response.statusCode == 200) {
      isLoading.value = false;
      if (decodeJson['code'] == 100) {
        var dataUser = ResponseUser.fromJson(decodeJson['data']);

        _prefs.dataUser = jsonEncode(dataUser.toJson()['user']);

        _prefs.tokenAuth = dataUser.authToken!;

        professional.value = Professional.fromJson(decodeJson['data']['user']);
      } else {
        throw decodeJson['message'];
      }
    } else {
      isLoading.value = false;
      throw decodeJson['message'];
    }
  }

  Future recoveryPassword(String email) async {
    isLoading.value = true;
    Map params = {
      "user": email,
    };
    var header = {
      "Content-Type": "application/json".toString(),
      Constants.accessToken: _prefs.tokenApp.toString()
    };
    var body = jsonEncode(params);
    final response = await http
        .post(Uri.parse(Constants.urlBaseAPI + '/onboarding/password-recovery'),
            headers: header, body: body)
        .timeout(const Duration(seconds: 25))
        .catchError((value) {
      isLoading.value = false;
      throw Strings.errorServeTimeOut;
    });
    Map<String, dynamic> decodeJson = json.decode(response.body);
    if (response.statusCode == 200) {
      isLoading.value = false;
      if (decodeJson['code'] == 100) {
        return decodeJson['message'];
      } else {
        throw decodeJson['message'];
      }
    } else {
      isLoading.value = false;
      throw decodeJson['message'];
    }
  }

  Future validateCode(String email, String code) async {
    isLoading.value = true;
    Map params = {"user": email, "code": code};
    var header = {
      "Content-Type": "application/json".toString(),
      Constants.accessToken: _prefs.tokenApp.toString()
    };
    var body = jsonEncode(params);
    final response = await http
        .post(Uri.parse(Constants.urlBaseAPI + '/onboarding/verify-code'),
            headers: header, body: body)
        .timeout(const Duration(seconds: 25))
        .catchError((value) {
      isLoading.value = false;
      throw Strings.errorServeTimeOut;
    });
    Map<String, dynamic> decodeJson = json.decode(response.body);
    if (response.statusCode == 200) {
      isLoading.value = false;
      if (decodeJson['code'] == 100) {
        return decodeJson['message'];
      } else {
        throw decodeJson['message'];
      }
    } else {
      isLoading.value = false;
      throw decodeJson['message'];
    }
  }

  Future changePassword(String email, String password) async {
    isLoading.value = true;
    var mapEncrypt = encryptPwdIv(password);
    Map params = {
      "email": email,
      "password": mapEncrypt['encrypted'],
      "iv": mapEncrypt['iv'],
    };
    var header = {
      "Content-Type": "application/json".toString(),
      Constants.accessToken: _prefs.tokenApp.toString()
    };
    var body = jsonEncode(params);
    final response = await http
        .post(Uri.parse(Constants.urlBaseAPI + '/onboarding/update-password'),
            headers: header, body: body)
        .timeout(const Duration(seconds: 25))
        .catchError((value) {
      isLoading.value = false;
      throw Strings.errorServeTimeOut;
    });
    Map<String, dynamic> decodeJson = json.decode(response.body);
    if (response.statusCode == 200) {
      isLoading.value = false;
      if (decodeJson['code'] == 100) {
        return decodeJson['message'];
      } else {
        throw decodeJson['message'];
      }
    } else {
      isLoading.value = false;
      throw decodeJson['message'];
    }
  }
  set updateDataMenu(DataMenu? credit) {
    dataMenu.value = credit!;
    update();
  }
}
