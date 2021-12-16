import 'package:feature_discovery/feature_discovery.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:toc_toc_prof/src/Services/provider_on_boarding.dart';
import 'package:toc_toc_prof/src/providers/userProvider.dart';
import 'package:toc_toc_prof/src/utils/colors.dart';
import 'package:toc_toc_prof/src/utils/preferences.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:toc_toc_prof/src/ui/onBoarding/splash.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Preferences().initPrefs();
  final providerOnBoarding = ProviderOnBoarding();
//  await providerOnBoarding.getAccessTokenApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
        const SystemUiOverlayStyle(statusBarColor: CustomColors.dark_blue_300)
    );
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);

    return /* FutureBuilder<Object>(
      builder: (context, snap){
        return MultiProvider(
          providers:[
            ChangeNotifierProvider(
              create: (_) => ProviderUser(),
            ),
          ]
        );
      },
      child:*/ GetMaterialApp(
        builder: (BuildContext context, Widget? child) {
          final MediaQueryData data = MediaQuery.of(context);
          return FeatureDiscovery(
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
        localizationsDelegates:  [
          AppLocalizations.delegate,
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



