import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:get/get.dart';
import 'package:toc_toc_prof/src/models/history/history_item.dart';
import 'package:toc_toc_prof/src/utils/constants.dart';
import 'package:toc_toc_prof/src/utils/preferences.dart';
import 'package:toc_toc_prof/src/utils/strings.dart';

class ProviderHistory extends GetxController {
  final _prefs = Preferences();
  var isLoading = false.obs;

  var listItems = <HistoryItems>[].obs;

//Get history items
  Future <List<HistoryItems>?> getHistoryOrder(BuildContext context, String startDate,
      String endDay, String offset, String limit) async {

    Map params = {
      "startDate": startDate,
      "endDate": endDay,
      "offset": offset,
      "limit": limit
    };
    isLoading.value = true;
    var header = {
      "Content-Type": "application/json".toString(),
      Constants.authToken: _prefs.tokenAuth.toString()
    };

    var body = jsonEncode(params);

    final response = await http
        .post(Uri.parse(Constants.urlBaseAPI + '/history/get'),
            headers: header, body: body)
        .timeout(const Duration(seconds: 25))
        .catchError((value) {
      isLoading.value = false;
      throw Strings.errorServeTimeOut;
    });

    List<HistoryItems> historyOrder =[];

    Map<String, dynamic> decodeJson = json.decode(response.body);
    if (response.statusCode == 200) {
      isLoading.value = false;
      if (decodeJson['code'] == 100) {
        for (var item in decodeJson['data']['items']) {
          final historyItem = HistoryItems.fromJson(item);
          historyOrder.add(historyItem);
        }
        listItems.value = historyOrder;
        return historyOrder;

      } else {
        isLoading.value = false;
        throw decodeJson['message'];
      }
    } else {
      isLoading.value = false;
      throw decodeJson['message'];
    }
  }
}
