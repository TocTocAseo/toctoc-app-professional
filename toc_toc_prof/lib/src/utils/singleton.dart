import 'package:flutter/material.dart';

class Singleton {

  static final Singleton _instance = Singleton._internal();
  factory Singleton() => _instance;
  Singleton._internal(){
    //init
  }
  /*Global app context*/
  BuildContext? contextGlobal;
}
final singleton = Singleton();