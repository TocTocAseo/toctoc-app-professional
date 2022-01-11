import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:toc_toc_prof/src/ui/onBoarding/login.dart';
import 'package:toc_toc_prof/src/ui/widgets/widgets_generic.dart';
import 'package:toc_toc_prof/src/utils/preferences.dart';
import 'package:toc_toc_prof/src/ui/home/menuDrawer/home_page.dart';
import 'package:toc_toc_prof/src/ui/onBoarding/tour.dart';
import 'package:toc_toc_prof/src/Services/provider_on_boarding.dart';

class Splash extends StatefulWidget {
  const Splash({Key? key}) : super(key: key);

  @override
  State<Splash> createState() => _SplashState();
}

class _SplashState extends State<Splash> with SingleTickerProviderStateMixin {
  AnimationController? _animationController;
  Preferences preferences = Preferences();

  @override
  void dispose() {
    _animationController!.dispose();
    super.dispose();
  }

  @override
  void initState() {
    _animationController = AnimationController(vsync: this, duration: const Duration(milliseconds: 1700));
    _animationController!.value = 0;
    _initAnimation();
    Future.delayed(const Duration(milliseconds: 3000),(){validateInitApp();});
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          height: MediaQuery.of(context).size.height,
          child: Lottie.asset('assets/lottie/splash.json',
              fit: BoxFit.fill,
              controller: _animationController,
              repeat: true,
              onLoaded: (composition) {
            _animationController!.duration = composition.duration;
          }),
        ),
      ),
    );
  }

   validateInitApp() async{
     final providerOnBoarding = ProviderOnBoarding();
     await providerOnBoarding.getAccessTokenApp();
    Get.off(()=>  preferences.tourShowed == true && preferences.tokenAuth != '0' ? const HomePage():
    preferences.tourShowed == true ? const Login():
    const Tour());
  }

  /*Init Animation*/
  _initAnimation() async {
    _animationController!.duration = const Duration(milliseconds: 1700);
    _animationController!.repeat();
  }
}
