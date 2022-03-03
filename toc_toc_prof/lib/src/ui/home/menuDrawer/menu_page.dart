import 'package:feature_discovery/feature_discovery.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:toc_toc_prof/main.dart';
import 'package:toc_toc_prof/src/Services/provider_on_boarding.dart';
import 'package:toc_toc_prof/src/models/data_menu.dart';
import 'package:toc_toc_prof/src/ui/onBoarding/login.dart';
import 'package:toc_toc_prof/src/ui/widgets/widgets_generic.dart';
import 'package:toc_toc_prof/src/utils/colors.dart';
import 'package:toc_toc_prof/src/utils/fonts.dart';
import 'package:toc_toc_prof/src/utils/functions_utils.dart';
import 'package:toc_toc_prof/src/utils/preferences.dart';
import 'package:toc_toc_prof/src/utils/strings.dart';

class MenuPage extends StatefulWidget {
  final DataMenu currentItem;
  final ValueChanged<DataMenu> onSelectedItem;

  const MenuPage(
      {Key? key, required this.currentItem, required this.onSelectedItem})
      : super(key: key);

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  final _prefs = Preferences();
  final providerOnBoarding = Get.put(ProviderOnBoarding());

  @override
  void initState() {
    WidgetsBinding.instance!.addPostFrameCallback((_) async {
      if (!_prefs.tourShowed) {
        FeatureDiscovery.discoverFeatures(context, getKeysGuide());
        _prefs.tourShowed = true;
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CustomColors.darkBlue,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Spacer(),
            ...getMenu().map(buildItemMenu).toList(),
            exitApp(context),
            const Spacer(
              flex: 1,
            )
          ],
        ),
      ),
    );
  }

  Widget itemTourGuide(DataMenu menu) {
    return DescribedFeatureOverlay(
      featureId: menu.key,
      // Unique id that identifies this overlay.
      targetColor: Colors.white,
      textColor: Colors.white,
      backgroundColor: CustomColors.gray,
      backgroundOpacity: 0.9,
      title: Text(
        menu.messageTutorial,
        style: const TextStyle(fontSize: 19, fontFamily: Fonts.fontSemiBold),
      ),
      pulseDuration: const Duration(seconds: 1),
      enablePulsingAnimation: true,
      overflowMode: OverflowMode.extendBackground,
      openDuration: const Duration(seconds: 1),
      tapTarget: Image.asset(
        menu.icon,
        width: 30,
        color: CustomColors.dark_blue_300,
      ),
      child: Image.asset(
        menu.icon,
        width: 30,
      ),
    );
  }

  Widget buildItemMenu(DataMenu menu) {
    return SizedBox(
      width: 190,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            selected: widget.currentItem == menu,
            selectedTileColor: Colors.white10,
            minLeadingWidth: 30,
            leading: itemTourGuide(menu),
            // Image.asset(menu.icon,width: 30,),
            //Icon(menu.icon,color: Colors.white,),
            title: Text(
              menu.title,
              maxLines: 1,
              style: const TextStyle(
                  color: Colors.white, fontFamily: Fonts.fontSemiBold),
            ),
            onTap: () => widget.onSelectedItem(menu),
          ),
          Container(
              margin: const EdgeInsets.symmetric(vertical: 2),
              width: 190,
              child: const Divider(
                height: 1,
                color: Colors.white24,
              ))
        ],
      ),
    );
  }

  Widget exitApp(BuildContext context) {
    return InkWell(
      onTap: () => openDialogCustom(context, "assets/imgs/ic_logout.png",
          Strings.logOutMessage, "", () => Get.back(), () async {
        await _prefs.clearPrefs();
        Navigator.of(context, rootNavigator: true).pushAndRemoveUntil(
            MaterialPageRoute(builder: (context) => const MyApp()),
                (Route<dynamic> route) => false);
       // await callAccessToken();
      }),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            selectedTileColor: Colors.white10,
            minLeadingWidth: 30,
            leading: Image.asset(
              "assets/imgs/ic_exit.png",
              width: 30,
            ),
            //Icon(menu.icon,color: Colors.white,),
            title: const Text(
              Strings.exitApp,
              maxLines: 1,
              style: TextStyle(
                  color: Colors.white, fontFamily: Fonts.fontSemiBold),
            ),
          ),
          Container(
              margin: const EdgeInsets.symmetric(vertical: 2),
              width: 190,
              child: const Divider(
                height: 1,
                color: Colors.white24,
              )),
        ],
      ),
    );
  }

  callAccessToken() async {
    checkConnection().then((value) async {
      if (value) {
        Future callUser = providerOnBoarding.getAccessTokenApp();
        await callUser.then((token) {
          pushReplaceAllPageCustom(const Login());
        }, onError: (error) {
          showSnackBarError(error);
        });
      } else {
        showSnackBarError(Strings.errorInternet);
      }
    });
  }
}
