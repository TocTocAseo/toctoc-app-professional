import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:toc_toc_prof/src/ui/onBoarding/login.dart';
import 'package:toc_toc_prof/src/ui/widgets/widgets_generic.dart';
import 'package:toc_toc_prof/src/utils/preferences.dart';
import 'package:toc_toc_prof/src/ui/home/menuDrawer/home_page.dart';
import 'package:toc_toc_prof/src/ui/onBoarding/tour.dart';


class Splash extends StatefulWidget {
  const Splash({Key? key}) : super(key: key);

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> with SingleTickerProviderStateMixin {
  late final AnimationController _animationController;
  Preferences preferences = Preferences();

  @override
  void initState(){
    _animationController = AnimationController(vsync: this);
    _animationController.addStatusListener((status) {
      if( status == AnimationStatus.completed){
        Get.off(()=>  preferences.tourShowed == true && preferences.tokenAuth != '0'
            ? const HomePage():
        preferences.tourShowed == true ? const Login():
        const Tour());
      }
    });
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        child: Lottie.asset(
            'assets/lottie/splash.json',fit: BoxFit.fill,
        controller: _animationController, onLoaded: (composition){
          _animationController
          ..duration = composition.duration
            ..forward();
            }),
      ),
    );
  }

  Widget validateInitApp(){
    if(preferences.tourShowed == true && preferences.tokenAuth != '0' ){
     return pushReplaceAllPageCustom( const HomePage());
    }else if(!preferences.tourShowed ){
      return pushReplaceAllPageCustom(const Login());
    }else{
      return pushReplaceAllPageCustom(const Tour());
    }

  }


}
