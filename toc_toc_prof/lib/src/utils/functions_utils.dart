
import 'dart:io';

import 'package:encrypt/encrypt.dart';
import 'package:flutter/material.dart' as ui ;
import 'package:toc_toc_prof/src/models/data_menu.dart';
import 'package:toc_toc_prof/src/ui/widgets/widgets_generic.dart';
import 'package:toc_toc_prof/src/utils/strings.dart';
import 'constants.dart';



  List<DataMenu> getMenu(){
    List<DataMenu> menu = [];
    menu.add( const DataMenu("Inicio","assets/imgs/ic_home.png",1));
    menu.add( const DataMenu("Mi perfil","assets/imgs/ic_perfi.png",2));
    menu.add(const DataMenu("Notificaciones","assets/imgs/ic_notifications.png",3));
    menu.add( const DataMenu("Historial","assets/imgs/ic_story.png",4));
    menu.add( const DataMenu("Centro de ayuda","assets/imgs/ic_help.png",5));

    return menu;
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
    platform = Strings.platformAndroid;//Is Android
  } else {
    platform = Strings.platformIos;//Is IOS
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

openDialogCustom(ui.BuildContext context,String image, String titleAlert,
    String textAlert, Function actionNegative,Function actionPositive) {
  return  ui.showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => alertCustomMessage(image,titleAlert, textAlert, actionNegative, actionPositive));
}





