
import 'package:flutter/services.dart';
import 'dart:async';

import 'package:toc_toc_prof/src/utils/singleton.dart';
import 'package:toc_toc_prof/src/utils/strings.dart';
import 'package:toc_toc_prof/src/utils/function_back.dart';
class _BackHandle {

  int _counter = 1;
  static const timeout = Duration(seconds: 1);
  static const ms = Duration(milliseconds: 1);
  Singleton singleton = Singleton();

  /*View alert*/
  Future<bool> callToast() async {
    startTimeout();
    if (_counter == 2) {
      SystemNavigator.pop();
    } else if (_counter == 1) {
      functions.openToast(Strings.exitAppMessage);
      _counter++;
      return false;
    }
    return false;
  }

  startTimeout([int? milliseconds]) {
    var duration = milliseconds == null ? timeout : ms * milliseconds;
    return Timer(duration, handleTimeout);
  }

  void handleTimeout() {
    _counter = 1;
  }
}

final backHandle = _BackHandle();