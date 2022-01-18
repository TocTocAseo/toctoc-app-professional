import 'dart:ui';

import 'package:flutter/animation.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_styled_toast/flutter_styled_toast.dart';
import 'package:toc_toc_prof/src/utils/fonts.dart';
import 'package:toc_toc_prof/src/utils/singleton.dart';

import 'colors.dart';

class FunctionsBack {

  Singleton singleton = Singleton();
  /*Toast message default*/
  openToast(String message) {
    showToast(message,
        context: singleton.contextGlobal,
        animation: StyledToastAnimation.slideFromBottomFade,
        reverseAnimation: StyledToastAnimation.slideToBottomFade,
        curve: Curves.linearToEaseOut,
        reverseCurve: Curves.fastOutSlowIn,
        textStyle: const TextStyle(
            fontSize: 15,
            color: CustomColors.white,
            fontFamily: Fonts.fontSemiBold),
        backgroundColor: CustomColors.dark_blue_300,
        textPadding: const EdgeInsets.symmetric(vertical: 10.0, horizontal: 15.0),
        borderRadius: const BorderRadius.vertical(
            top: Radius.elliptical(20.0, 20.0),
            bottom: Radius.elliptical(20.0, 20.0)),
        textAlign: TextAlign.center,
        textDirection: TextDirection.ltr);
  }
}
final functions = FunctionsBack();