import 'package:feature_discovery/feature_discovery.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';
import 'package:get/get.dart';
import 'package:toc_toc_prof/src/Services/provider_history.dart';
import 'package:toc_toc_prof/src/animations/animate_button.dart';
import 'package:toc_toc_prof/src/models/address.dart';
import 'package:toc_toc_prof/src/models/history/history_item.dart';
import 'package:toc_toc_prof/src/models/user.dart';
import 'package:toc_toc_prof/src/ui/home/sectionsMenu/History/history_page_specific_dates.dart';
import 'package:toc_toc_prof/src/ui/home/sectionsMenu/History/sub_order_page.dart';
import 'package:toc_toc_prof/src/ui/widgets/widgets_generic.dart';
import 'package:toc_toc_prof/src/utils/back_handle.dart';
import 'package:toc_toc_prof/src/utils/colors.dart';
import 'package:toc_toc_prof/src/utils/constants.dart';
import 'package:toc_toc_prof/src/utils/fonts.dart';
import 'package:toc_toc_prof/src/utils/functions_utils.dart';
import 'package:toc_toc_prof/src/utils/preferences.dart';
import 'package:toc_toc_prof/src/utils/singleton.dart';
import 'package:toc_toc_prof/src/utils/strings.dart';
import 'package:transparent_image/transparent_image.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({Key? key}) : super(key: key);

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  final _prefs = Preferences();
  final controllerHistory = Get.put(ProviderHistory());
  //end day
  DateTime now = DateTime.now();


  @override
  void initState() {
    if (!_prefs.tourShowedNotification) {
      FeatureDiscovery.discoverFeatures(context, const <String>{
        Constants.keySearch,
      });
      _prefs.tourShowedNotification = true;
    }

    actionDateHistory();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    singleton.contextGlobal = context;
    bool hasData = true;
    return Scaffold(
      body: WillPopScope(
        onWillPop: backHandle.callToast,
        child: Column(
          children: [
            appBar(),
            hasData
                ? hasNotifications(context)
                : isEmpty(context, Strings.sorry, Strings.noServices)
          ],
        ),
      ),
    );
  }
Widget appBar(){
    return  appBarCustom(
        context,
        Strings.history,
        IconButton(
          icon: const Icon(
            Icons.menu,
            color: Colors.white,
          ),
          onPressed: () => ZoomDrawer.of(context)!.toggle(),
        ),
        InkWell(
          onTap: () {
            pushPageCustom( const HistoryPageSpecificDates() );
          },
          child:  const DescribedFeatureOverlay(
              featureId: Constants.keySearch,
              // Unique id that identifies this overlay.
              targetColor: CustomColors.dark_blue_300,
              textColor: Colors.white,
              backgroundColor: CustomColors.dark_blue_300,
              backgroundOpacity: 0.9,
              title: Text(
                Strings.msgTutorialSearch,
                style: TextStyle(fontSize: 19, fontFamily: Fonts.fontSemiBold),
              ),
              pulseDuration: Duration(seconds: 1),
              enablePulsingAnimation: true,
              overflowMode: OverflowMode.extendBackground,
              openDuration: Duration(seconds: 1),
            tapTarget: Image(
              image: AssetImage('assets/imgs/ic_history.png'),
              height: 20,
            ),
            child: Image(
              image: AssetImage('assets/imgs/ic_history.png'),
              height: 20,
            ),
          )
        ));
}
  Widget hasNotifications(BuildContext context) {
    return AnimationLimiter(
      child: Expanded(
          child: listHistory())
    );
  }
  Widget listHistory(){
    return Obx(
        () => controllerHistory.listItems.isEmpty?emptyHistory():ListView.builder(
          padding: const EdgeInsets.all(0.0),
          shrinkWrap: true,
          itemCount: controllerHistory.listItems.length,
          scrollDirection: Axis.vertical,
          itemBuilder: (BuildContext context, int index) {
            return AnimationConfiguration.staggeredList(
                position: index,
                delay: const Duration(milliseconds: 100),
                duration: const Duration(milliseconds: 100),
                child: SlideAnimation(
                  verticalOffset: 10.0,
                  curve: Curves.decelerate,
                  child: FadeInAnimation(
                    child: itemHistory(context, controllerHistory.listItems[index].user,
                        controllerHistory.listItems[index].address,
                        controllerHistory.listItems[index]
                    ),
                  ),
                ));
          },
        ),
    );
  }
  Widget emptyHistory(){
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(left: 15,right: 15,top: 15),
      decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(15),
            topRight: Radius.circular(15),
          )
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          Image.asset( "assets/imgs/ic_empty.png",
            width: 150,
            fit: BoxFit.fill,),
          const SizedBox(height: 30,),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 40),
            child: const Text(
              Strings.noOrder,
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontSize: 19,
                  fontFamily: Fonts.fontBook,
                  color: CustomColors.dark_blue_300
              ),
            ),
          ),
        ],
      ),
    );
  }

  itemHistory(BuildContext context, User? user, Address? address, HistoryItems historyItems) {
    return Padding(
      padding: const EdgeInsets.only(top: 20, left: 10, right: 10),
      child: Container(
          decoration: const BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(12)),
              color: CustomColors.white),
          child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(width: 10),
                  //Image
                  Column(
                    children: [
                      Container(
                        decoration: const BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(12))),
                        child:
                        (user?.photoUrl??'null').contains('null') ?   const Image(
                              height: 80,
                              width: 80,
                              image: AssetImage('assets/imgs/ic_empty.png'),
                            ):
                        FadeInImage.memoryNetwork(
                          fit: BoxFit.fill,
                          placeholder: kTransparentImage,
                          image: user?.photoUrl??
                              'assets/imgs/ic_empty.png',
                          height: 60,
                          width: 60,

                        ),
                      )
                    ],
                  ),
                  const SizedBox(width: 10),
                  //Information
                  Container(
                    width: MediaQuery.of(context).size.width * 0.6,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                         Text(
                          (user?.fullName??""),
                          style: const TextStyle(
                              color: CustomColors.light_blue,
                              fontSize: 18,
                              fontFamily: Fonts.fontSemiBold),
                        ),
                        SizedBox(width: 10),
                         Text(
                         ((address?.typeStreet??"") + " "+ (address?.street??"")
                           +" #"+(address?.streetNumber??"")),
                          style: const TextStyle(
                              color: CustomColors.grayText,
                              fontSize: 16,
                              fontFamily: Fonts.fontBook),
                        ),
                        SizedBox(height: 10),
                        SizedBox(
                          width: 100,
                          height: 30,
                          child: AnimateButton(
                            pressEvent: () {
                              pushPageCustom( SubOrderPage(historyItems: historyItems,));
                            },
                            body: Container(
                              decoration: BoxDecoration(
                                  border: Border.all(
                                      color: CustomColors.light_blue
                                          .withOpacity(0.5)),
                                  color: CustomColors.extra_light_blue
                                      .withOpacity(0.1),
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(5))),
                              child: Center(
                                child: Text(
                                  Strings.viewDetail,
                                  style: TextStyle(
                                    fontFamily: Fonts.fontMedium,
                                    fontSize: 16,
                                    color: CustomColors.light_blue
                                        .withOpacity(0.5),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                  //Detail button
                ],
              ))),
    );
  }

  void actionDateHistory() {
    checkConnection().then((value) async {
      if (value) {
      var formattedDate =   formatDate(now,'yyyy-MM-dd', "es_CO");
        Future <List<HistoryItems>?>getHistory = controllerHistory.getHistoryOrder(
            context, "2021-01-01", formattedDate, "0", "10");
        await getHistory.then((response) {
        }, onError: (error) {
          showSnackBarError(error);
        });
      } else {
        showSnackBarError(Strings.errorInternet);
      }
    });
  }
}
