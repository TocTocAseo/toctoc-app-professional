import 'dart:convert';

import 'package:get/get.dart';

import 'package:http/http.dart' as http;
import 'package:toc_toc_prof/src/models/order.dart';
import 'package:toc_toc_prof/src/utils/constants.dart';
import 'package:toc_toc_prof/src/utils/preferences.dart';
import 'package:toc_toc_prof/src/utils/strings.dart';

class ControllerOrder extends GetxController {
  final _prefs = Preferences();
  var isLoading = false.obs;

  var listOrderSchedule = <Order>[].obs;

  Future<List<Order>> getLtsOrders() async {
    isLoading.value = true;
    var header = {
      "Content-Type": "application/json".toString(),
      Constants.authToken: _prefs.tokenAuth.toString()
    };
    final response = await http
        .get(Uri.parse(Constants.urlBaseAPI + '/order/current'),
            headers: header)
        .timeout(const Duration(seconds: 25))
        .catchError((value) {
      isLoading.value = false;
      throw Strings.errorServeTimeOut;
    });
    final List<Order> listOrders = [];
    Map<String, dynamic> decodeJson = json.decode(response.body);
    if (response.statusCode == 200) {
      isLoading.value = false;
      if (decodeJson['code'] == 100) {
        for (var item in decodeJson['data']['items']) {
          final order = Order.fromJson(item);
          listOrders.add(order);
        }
        listOrderSchedule.value = listOrders;
        return listOrders;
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
