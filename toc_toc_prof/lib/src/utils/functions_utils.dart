import 'dart:io';
import 'package:encrypt/encrypt.dart';
import 'package:flutter/material.dart' as ui;
import 'package:intl/intl.dart';
import 'package:toc_toc_prof/src/models/address.dart';
import 'package:toc_toc_prof/src/models/data_menu.dart';
import 'package:toc_toc_prof/src/models/order/status_tracking.dart';
import 'package:toc_toc_prof/src/ui/widgets/widgets_generic.dart';

import 'package:toc_toc_prof/src/utils/strings.dart';
import 'package:url_launcher/url_launcher.dart';
import 'constants.dart';


Pattern patternEmail = r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$';
Pattern patternPassword = r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)[A-Za-z\d\W\_].{7,}$';
Pattern validateNum = r'^[0-9]{0,}$';

List<DataMenu> getMenu() {
  List<DataMenu> menu = [];
  menu.add(const DataMenu("Inicio", "assets/imgs/ic_home.png", 1,Constants.keyHome,Strings.msgTutorialHomeMenu));
  menu.add(const DataMenu("Mi perfil", "assets/imgs/ic_perfi.png", 2,Constants.keyProfile,Strings.msgTutorialHomeProfile));
  menu.add(const DataMenu("Notificaciones", "assets/imgs/ic_notifications.png", 3,Constants.keyNotifications,Strings.msgTutorialHomeNot));
  menu.add(const DataMenu("Historial", "assets/imgs/ic_story.png", 4,Constants.keyHistory,Strings.msgTutorialHomeHistory));
  menu.add(const DataMenu("Centro de ayuda", "assets/imgs/ic_help.png", 5,Constants.keyHelp,Strings.msgTutorialHomeHelp));

  return menu;
}


List<String> getKeysGuide() {
  return  [Constants.keyHome,Constants.keyProfile,Constants.keyNotifications,Constants.keyHistory,Constants.keyHelp, Constants.keySearch];
}

bool validateUrl(String url){
  return url.contains("null")?false:true;
}

bool validatePwd(String password) {
  RegExp regExp = RegExp(patternPassword as String);
  if(password.isEmpty)return false;
  if(regExp.hasMatch(password)){
    return true;
  } else {
    return false;
  }
}

/*Encrypt password with iv*/
Map encryptPwdIv(String value) {
  var key = Key.fromUtf8(Constants.keyEncrypt);
  var iv = IV.fromSecureRandom(16);
  var encryption = Encrypter(AES(key, mode: AESMode.ctr, padding: null));
  var iv16 = iv.base16;
  var encrypted = encryption.encrypt(value, iv: iv);
  var encrypted16 = encrypted.base16;
  Map jsonEncrypted = {
    'iv': iv16,
    'encrypted': encrypted16,
  };
  print(iv16);
  print(encrypted16);
  return jsonEncrypted;
}

/*Platform device*/
String platformDevice() {
  var platform = '';
  bool validatePlatform = Platform.isIOS == true ? false : true;
  if (validatePlatform) {
    platform = Strings.platformAndroid; //Is Android
  } else {
    platform = Strings.platformIos; //Is IOS
  }
  return platform;
}

/*Connection*/
Future<bool> checkConnection() async {
  bool hasConnection = false;
  try {
    final result = await InternetAddress.lookup('google.com');
    if (result.isNotEmpty && result[0].rawAddress.isNotEmpty) {
      hasConnection = true;
    } else {
      hasConnection = false;
    }
  } on SocketException catch (_) {
    hasConnection = false;
  }
  return hasConnection;
}

openDialogCustom(ui.BuildContext context, String image, String titleAlert,
    String textAlert, Function actionNegative, Function actionPositive) {
  return ui.showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => alertCustomMessage(
          image, titleAlert, textAlert, actionNegative, actionPositive));
}
// 'dd-MM-yyyy', "es_CO"
//'h:mm a', "es_CO"
String formatDate(DateTime date, String pattern, String locale) {
  final formatDateFirst = DateFormat(pattern, locale);
  return formatDateFirst.format(date);
}

String typeService(String service) {
  switch (service) {
    case "specific":
      return Constants.specific;
    case "general":
      return Constants.general;
    case "gang":
      return Constants.gang;
    default:
      return Constants.specific;
  }
}

String addressClient(Address address) {
 return (address.typeStreet??'') +" "+(address.street??'')+" # "+(address.streetNumber??'');
}

openWAZE(String latitude,String longitude) async {
  var url = 'https://www.waze.com/ul?ll=$latitude%2C$longitude&navigate=yes&zoom=17';
  if (await canLaunch(url)) {
    await launch(url);
  } else {
    throw 'Could not launch $url';
  }
}

openGoogleMaps(String latitude,String longitude) async {
  var url =  'https://maps.google.com/?q=$latitude,$longitude&dir_action=navigate&travelmodel=driving';
  if (await canLaunch(url)) {
    await launch(url);
  } else {
    throw 'Could not launch $url';
  }
}

List<StatusTracking> validateStatusOrder(List<StatusTracking> ltsStatus,StatusTracking statusOrder){
  List<StatusTracking> ltsStatusValidate = [];
  bool found = false;
  for (var status in ltsStatus) {
    if(status.id == statusOrder.id
      //  &&status.id!=2&&status.id!=5
    ){
      status.isActive = true;
      ltsStatusValidate.add(status);
      found = true;
    }else
      //if(status.id!=2&&status.id!=5)
    {
      status.isActive=!found;
      ltsStatusValidate.add(status);
    }
  }
  return ltsStatusValidate;
}
