import 'package:feature_discovery/feature_discovery.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:rxdart/rxdart.dart';
import 'package:toc_toc_prof/src/Services/provider_notification.dart';
import 'package:toc_toc_prof/src/Services/provider_on_boarding.dart';
import 'package:toc_toc_prof/src/Services/push_notifications/notification_push.dart';
import 'package:toc_toc_prof/src/models/notification/notification_professional.dart';
import 'package:toc_toc_prof/src/utils/colors.dart';
import 'package:toc_toc_prof/src/utils/preferences.dart';
import 'package:toc_toc_prof/src/ui/onBoarding/splash.dart';


FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
final BehaviorSubject<ReceivedNotificationVO> didReceiveLocalNotificationSubject = BehaviorSubject<ReceivedNotificationVO>();
final BehaviorSubject<String> selectNotificationSubject = BehaviorSubject<String>();


Future<void> main() async {
  //Push notifications
  WidgetsFlutterBinding.ensureInitialized();
  await Preferences().initPrefs();
  await NotificationsPushServices.initializeApp();

  var initializationSettingsAndroid = AndroidInitializationSettings('@mipmap/ic_launcher');
  var initializationSettingsIOS = IOSInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
      onDidReceiveLocalNotification:
          (int? id, String? title, String? body, String? payload) async {
        didReceiveLocalNotificationSubject.add(ReceivedNotificationVO(
            id: id, title: title, body: body, payload: payload));
      });
  var initializationSettings = InitializationSettings(
      android: initializationSettingsAndroid, iOS: initializationSettingsIOS);
  await flutterLocalNotificationsPlugin.initialize(initializationSettings,
      onSelectNotification: (String? payload) async {
        if (payload != null) {
          debugPrint('notification payload: ' + payload);
        }
        selectNotificationSubject.add(payload!);
      });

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
    NotificationsPushServices.dataNotification.listen((event) {
      print("MyApp: ${event['isLocal']}");
      if(event['isLocal']){
        _showNotification(event['title'],event['description']);
      }else{
        _launchNotification(event['type']);
      }

    });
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


  void _showNotification(String title, String description) async {
    var androidPlatformChannelSpecifics = AndroidNotificationDetails(
        'your channel id', 'your channel name', channelDescription: 'your channel description',
        importance: Importance.max, priority: Priority.high);
    var iOSPlatformChannelSpecifics = IOSNotificationDetails(
        presentAlert: true, presentBadge: true, presentSound: true);
    var platformChannelSpecifics = NotificationDetails(
        android: androidPlatformChannelSpecifics,
        iOS: iOSPlatformChannelSpecifics);
    await flutterLocalNotificationsPlugin.show(
        0, title, description, platformChannelSpecifics,
        payload: 'Default_Sound');
  }

  _launchNotification(String typeNotification ){

    switch (typeNotification){
      case 'notification':
      //navigatorKey.currentState!.pushNamed('notifications');
        break;
      case 'event':
      //navigatorKey.currentState!.pushNamed('event');
        break;
      case 'communication':
      //navigatorKey.currentState!.pushNamed('communication');
        break;
      case 'stereo'://Request quotation user
      //navigatorKey.currentState!.pushNamed('stereo');
        break;
      case 'directory':
      //navigatorKey.currentState!.pushNamed('directory');
        break;
      default:
      // navigatorKey.currentState!.pushNamed('notifications');
        break;
    }


  }

  void flutterInitLocalNotification() async {
    const AndroidInitializationSettings initializationSettingsAndroid =
    AndroidInitializationSettings('@mipmap/ic_push');
    final IOSInitializationSettings initializationSettingsIOS =
    IOSInitializationSettings(
        requestAlertPermission: true,
        requestBadgePermission: true,
        requestSoundPermission: true);
    final InitializationSettings initializationSettings =
    InitializationSettings(
        android: initializationSettingsAndroid,
        iOS: initializationSettingsIOS);
    await flutterLocalNotificationsPlugin.initialize(initializationSettings,
        onSelectNotification: (String? payload) async {
          if (payload != null) {
            debugPrint('notification payload: $payload');
          }
        });
  }
}

