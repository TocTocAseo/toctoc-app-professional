import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:toc_toc_prof/src/utils/preferences.dart';
import 'package:toc_toc_prof/src/ui/home/home_page.dart';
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
        Get.off(()=>  preferences.tourShowed ? const HomePage() :const Tour());
      }
    });
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        height: double.infinity,
        width: double.infinity,
        child: Lottie.asset('assets/lottie/splashtoctoc.json',fit: BoxFit.fill,
        controller: _animationController, onLoaded: (composition){
          _animationController
          ..duration = composition.duration
            ..forward();
            }),
      ),
    );
  }
}
