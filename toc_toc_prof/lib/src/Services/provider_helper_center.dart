import 'dart:convert';

import 'package:get/get.dart';
import 'package:toc_toc_prof/src/models/helperCenter/number.dart';
import 'package:toc_toc_prof/src/utils/constants.dart';

import 'package:http/http.dart' as http;
import 'package:toc_toc_prof/src/utils/preferences.dart';
import 'package:toc_toc_prof/src/utils/strings.dart';

class ProviderHelperCenter extends GetxController{
  final _prefs = Preferences();
  var isLoading = false.obs;
  var listHelperCenter = <Numbers>[].obs;

  Future<List<Numbers>> getNumbers () async{
    isLoading.value = true;
    var header = {
      "Content-Type": "application/json".toString(),
      Constants.authToken: _prefs.tokenAuth.toString()
    };
    final response = await http.get(Uri.parse(Constants.urlBaseAPI + '/helpcenter/get'),
        headers: header
    ).timeout(const Duration(seconds: 25)).catchError((value) {
      isLoading.value = false;
      throw Strings.errorServeTimeOut;
    });

    final List<Numbers> lisNumbers = [];
    Map<String, dynamic> decodeJson = json.decode(response.body);
    if(response.statusCode ==200){
      isLoading.value = false;
      if(decodeJson['code'] == 100){
        for(var item in decodeJson['data']['items']){
          final num = Numbers.fromJson(item);
          lisNumbers.add(num);
        }
        listHelperCenter.value = lisNumbers;
        return lisNumbers;

      }else{
        isLoading.value = false;
        throw decodeJson['message'];
      }

    }else{
      isLoading.value = false;
      throw decodeJson['message'];
    }
  }

}