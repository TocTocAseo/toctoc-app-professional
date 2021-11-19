
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:toc_toc_prof/src/models/data_menu.dart';



  List<DataMenu> getMenu(){
    List<DataMenu> menu = [];
    menu.add(const DataMenu("Mi perfil","assets/imgs/ic_perfi.png",1));
    menu.add(const DataMenu("Inicio","assets/imgs/ic_home.png",1));
    menu.add(const DataMenu("Notificaciones","assets/imgs/ic_notifications.png",1));
    menu.add(const DataMenu("Historial","assets/imgs/ic_story.png",1));
    menu.add(const DataMenu("Centro de ayuda","assets/imgs/ic_help.png",1));
    menu.add(const DataMenu("Cerrar sesión","assets/imgs/ic_exit.png",1));
    return menu;
  }

MaterialColor generateMaterialColor(Color color) {
  return MaterialColor(color.value, {
    50: tintColor(color, 0.9),
    100: tintColor(color, 0.8),
    200: tintColor(color, 0.6),
    300: tintColor(color, 0.4),
    400: tintColor(color, 0.2),
    500: color,
    600: shadeColor(color, 0.1),
    700: shadeColor(color, 0.2),
    800: shadeColor(color, 0.3),
    900: shadeColor(color, 0.4),
  });
}

int tintValue(int value, double factor) =>
    max(0, min((value + ((255 - value) * factor)).round(), 255));

Color tintColor(Color color, double factor) => Color.fromRGBO(
    tintValue(color.red, factor),
    tintValue(color.green, factor),
    tintValue(color.blue, factor),
    1);

int shadeValue(int value, double factor) =>
    max(0, min(value - (value * factor).round(), 255));

Color shadeColor(Color color, double factor) => Color.fromRGBO(
    shadeValue(color.red, factor),
    shadeValue(color.green, factor),
    shadeValue(color.blue, factor),
    1);

