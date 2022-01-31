import 'package:feature_discovery/feature_discovery.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:toc_toc_prof/src/Services/provider_notification.dart';
import 'package:toc_toc_prof/src/Services/provider_on_boarding.dart';
import 'package:toc_toc_prof/src/Services/push_notifications/notification_push.dart';
import 'package:toc_toc_prof/src/utils/colors.dart';
import 'package:toc_toc_prof/src/utils/preferences.dart';
import 'package:toc_toc_prof/src/ui/onBoarding/splash.dart';

Future<void> main() async {
  //Push notifications
  WidgetsFlutterBinding.ensureInitialized();
  await NotificationsPushServices.initializeApp();

  WidgetsFlutterBinding.ensureInitialized();
  await Preferences().initPrefs();
  final providerOnBoarding = ProviderOnBoarding();
//  await providerOnBoarding.getAccessTokenApp();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  State<MyApp> createState() => _MyAppState();
}
class _MyAppState extends State<MyApp> {

  final GlobalKey<ScaffoldMessengerState> scaffoldKey = GlobalKey<ScaffoldMessengerState>();
  final controllerNotification = Get.put(ProviderNotifications());

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance!.addPostFrameCallback((_) async {
    });
    NotificationsPushServices.messagesStream.listen((event) {
      print("MyApp: ${event}");
      controllerNotification.icon.value = "ic_notification_red.png";
    }
    );
  }
  @override
  Widget build(BuildContext context) {

    SystemChrome.setSystemUIOverlayStyle(
        const SystemUiOverlayStyle(statusBarColor: CustomColors.dark_blue_300)
    );
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);

    return  GetMaterialApp(
      scaffoldMessengerKey: scaffoldKey,
      builder: (BuildContext context, Widget? child) {
        final MediaQueryData data = MediaQuery.of(context);
        return  FeatureDiscovery(
          recordStepsInSharedPreferences: false,
          child: MediaQuery(
            data: data.copyWith(textScaleFactor: 1.0),
            child: child!,
          ),
        );
      },
      debugShowCheckedModeBanner: false,
      title: 'TocToc Professional',
      theme: ThemeData(
        scaffoldBackgroundColor: CustomColors.backgroundColor,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      localizationsDelegates: const [
        //  AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('en', ''), // English, no country code
        Locale('es', ''), // Spanish, no country code
      ],
      home: const Splash(),
    );
  }
}

