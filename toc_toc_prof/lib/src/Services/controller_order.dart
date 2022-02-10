import 'dart:convert';

import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import 'package:http/http.dart' as http;
import 'package:toc_toc_prof/src/models/order.dart';
import 'package:toc_toc_prof/src/models/order/status_tracking.dart';
import 'package:toc_toc_prof/src/models/order/suborder.dart';
import 'package:toc_toc_prof/src/utils/constants.dart';
import 'package:toc_toc_prof/src/utils/preferences.dart';
import 'package:toc_toc_prof/src/utils/strings.dart';

class ControllerOrder extends GetxController {
  final _prefs = Preferences();
  var isLoading = false.obs;

  var listOrderSchedule = <Order>[].obs;
  var listMarkerLocation = <Marker>[].obs;
  var listStatusTrackingOrder = <StatusTracking>[].obs;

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
        listOrderSchedule.value = [];
        isLoading.value = false;
        throw decodeJson['message'];
      }
    } else {
      listOrderSchedule.value = [];
      isLoading.value = false;
      throw decodeJson['message'];
    }
  }

  Future<List<Suborder>> getSuborder (String id)async {
    Map params = {
      "suborder": id
    };
    isLoading.value = true;
    var header = {
      "Content-Type": "application/json".toString(),
      Constants.authToken: _prefs.tokenAuth.toString()
    };
    var body = jsonEncode(params);

    final response = await http.post(Uri.parse(
        Constants.urlBaseAPI + '/order/suborder'
    ), headers: header, body: body).timeout(const Duration(seconds: 25))
        .catchError((value) {
      isLoading.value = false;
      throw Strings.errorServeTimeOut;
    });
     final List<Suborder> suborder = [];
    Map<String, dynamic> decodeJson = json.decode(response.body);
    if (response.statusCode ==200){
      if(decodeJson['code'] == 100){
        for (var item in decodeJson ['data'] ['items']) {
          final notifications = Suborder.fromJson(item);
          suborder.add(notifications);
        }
        isLoading.value = false;
        return suborder;
      }else {
        isLoading.value = false;
        throw decodeJson['message'];
      }
    }else {
      isLoading.value = false;
      throw decodeJson['message'];
    }
  }

  Future<List<StatusTracking>> getLtsStatusTracking() async {
    isLoading.value = true;
    var header = {
      "Content-Type": "application/json".toString(),
      Constants.authToken: _prefs.tokenAuth.toString()
    };
    final response = await http
        .get(Uri.parse(Constants.urlBaseAPI + '/order/list-status.suborders'),
            headers: header)
        .timeout(const Duration(seconds: 25))
        .catchError((value) {
      isLoading.value = false;
      throw Strings.errorServeTimeOut;
    });
    final List<StatusTracking> listStatus = [];
    Map<String, dynamic> decodeJson = json.decode(response.body);
    if (response.statusCode == 200) {
      isLoading.value = false;
      if (decodeJson['code'] == 100) {
        for (var item in decodeJson['data']['items']) {
          final status = StatusTracking.fromJson(item);
          listStatus.add(status);
        }
        //listStatusTrackingOrder.value = listStatus;
        return listStatus;
      } else {
        isLoading.value = false;
        throw decodeJson['message'];
      }
    } else {
      isLoading.value = false;
      throw decodeJson['message'];
    }
  }

  Future changeStatusOrder(
      String userId, String subOrderId, String statusId) async {
    Map params = {
      "suborder": subOrderId,
      "userId": userId,
      "suborderStatus": statusId
    };
    isLoading.value = true;
    var header = {
      "Content-Type": "application/json".toString(),
      Constants.authToken: _prefs.tokenAuth.toString()
    };
    var body = jsonEncode(params);

    final response = await http
        .post(Uri.parse(Constants.urlBaseAPI + '/order/change-status'),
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
        isLoading.value = false;
        throw decodeJson['message'];
      }
    } else {
      isLoading.value = false;
      throw decodeJson['message'];
    }
  }


  Future<bool> userComment (String id, String comment)async {
    Map params = {
      "suborder": id,
      "comment": comment
    };
    isLoading.value = true;
    var header = {
      "Content-Type": "application/json".toString(),
      Constants.authToken: _prefs.tokenAuth.toString()
    };
    var body = jsonEncode(params);

    final response = await http.post(Uri.parse(
        Constants.urlBaseAPI + '/order/comment-suborder'
    ), headers: header, body: body).timeout(const Duration(seconds: 25))
        .catchError((value) {
      isLoading.value = false;
      throw Strings.errorServeTimeOut;
    });
    Map<String, dynamic> decodeJson = json.decode(response.body);
    if (response.statusCode ==200){
      if(decodeJson['code'] == 100){
        isLoading.value = false;
        return true;
      }else {
        isLoading.value = false;
        throw decodeJson['message'];
      }
    }else {
      isLoading.value = false;
      throw decodeJson['message'];
    }
  }
  Future<bool> userRating (String id, String rate)async {
    Map params = {
      "suborder": id,
      "rate": rate
    };
    isLoading.value = true;
    var header = {
      "Content-Type": "application/json".toString(),
      Constants.authToken: _prefs.tokenAuth.toString()
    };
    var body = jsonEncode(params);

    final response = await http.post(Uri.parse(
        Constants.urlBaseAPI + '/order/rate-user'
    ), headers: header, body: body).timeout(const Duration(seconds: 25))
        .catchError((value) {
      isLoading.value = false;
      throw Strings.errorServeTimeOut;
    });
    Map<String, dynamic> decodeJson = json.decode(response.body);
    if (response.statusCode ==200){
      if(decodeJson['code'] == 100){
        isLoading.value = false;
        return true;
      }else {
        isLoading.value = false;
        throw decodeJson['message'];
      }
    }else {
      isLoading.value = false;
      throw decodeJson['message'];
    }
  }
}
