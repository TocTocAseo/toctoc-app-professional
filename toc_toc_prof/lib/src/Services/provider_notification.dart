import 'dart:convert';

import 'package:get/get.dart';
import 'package:toc_toc_prof/src/utils/constants.dart';
import 'package:http/http.dart' as http;
import 'package:toc_toc_prof/src/utils/preferences.dart';
import 'package:toc_toc_prof/src/models/notification/notification_professional.dart';
import 'package:toc_toc_prof/src/utils/strings.dart';

class ProviderNotifications extends GetxController{
  final _prefs = Preferences();
  var isLoading = false.obs;
  var listNotification = <ItemsNotifications>[].obs;
  RxString icon = "ic_notification_white.png".obs;

  //Get notifications
 Future<List<ItemsNotifications>>getNotifications ()async {
   isLoading.value = true;
   var header = {
     "Content-Type": "application/json".toString(),
     Constants.authToken: _prefs.tokenAuth.toString()
   };

   final response = await http.get(Uri.parse(Constants.urlBaseAPI + '/notification/get'),
   headers: header
   ).timeout(const Duration(seconds: 25)).catchError((value) {
     isLoading.value = false;
     throw Strings.errorServeTimeOut;
   });

   final List<ItemsNotifications> listNotif = [];
   Map<String,dynamic> decodeJson = json.decode(response.body);
   if(response.statusCode ==200){
     isLoading.value = false;
      if(decodeJson['code'] == 100){
        for (var item in decodeJson['data']['items']) {
          final notifications = ItemsNotifications.fromJson(item);
          listNotif.add(notifications);
        }
        listNotification.value = listNotif;
        return  listNotif;
      }else{
        isLoading.value = false;
        throw decodeJson['message'];
      }
   }else{
     listNotification.value = [];
     isLoading.value = false;
     throw decodeJson['message'];
   }
 }

  set updateInProgressCredit(String? credit) {
    icon.value = credit!;
    update();
  }

 //Delete notification
Future <int> deleteNotification (String id)async {
   Map params = {
     "notificacion": id
   };
   isLoading.value = true;
   var header = {
     "Content-Type": "application/json".toString(),
     Constants.authToken: _prefs.tokenAuth.toString()
   };
   var body = jsonEncode(params);
   final response = await http.post(Uri.parse(
     Constants.urlBaseAPI + '/notification/delete'
   ), headers: header, body: body).timeout(const Duration(seconds: 25))
       .catchError((value) {
     isLoading.value = false;
     throw Strings.errorServeTimeOut;
   });
   Map<String, dynamic> decodedJson = json.decode(response.body);
   if (response.statusCode ==200){
     return 200;
   }else {
     isLoading.value = false;
     return 0;
   }
}

}
