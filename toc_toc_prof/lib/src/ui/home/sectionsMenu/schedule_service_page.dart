import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:toc_toc_prof/src/Services/controller_order.dart';
import 'package:toc_toc_prof/src/Services/provider_notification.dart';
import 'package:toc_toc_prof/src/Services/provider_on_boarding.dart';
import 'package:toc_toc_prof/src/models/order.dart';
import 'package:toc_toc_prof/src/models/user.dart';
import 'package:toc_toc_prof/src/ui/home/sectionsMenu/notifications_page.dart';
import 'package:toc_toc_prof/src/ui/home/sectionsMenu/order/detail_service_page.dart';
import 'package:toc_toc_prof/src/ui/home/widgetsServicesSchedule/widgets.dart';
import 'package:toc_toc_prof/src/ui/widgets/loading_progress.dart';
import 'package:toc_toc_prof/src/ui/widgets/widgets_generic.dart';
import 'package:toc_toc_prof/src/utils/back_handle.dart';
import 'package:toc_toc_prof/src/utils/colors.dart';
import 'package:toc_toc_prof/src/utils/fonts.dart';
import 'package:toc_toc_prof/src/utils/functions_utils.dart';
import 'package:toc_toc_prof/src/utils/preferences.dart';
import 'package:toc_toc_prof/src/utils/singleton.dart';
import 'package:toc_toc_prof/src/utils/strings.dart';

class ScheduleServicePage extends StatefulWidget {
  const ScheduleServicePage({Key? key}) : super(key: key);

  @override
  State<ScheduleServicePage> createState() => _ScheduleServicePageState();
}

class _ScheduleServicePageState extends State<ScheduleServicePage> {
  final controllerOrder = Get.put(ControllerOrder());
  final controllerNotification = Get.find<ProviderNotifications>();
  final controllerOnBoarding = Get.find<ProviderOnBoarding>();
  final _prefs = Preferences();
  var user = User.fromJson(jsonDecode(Preferences().dataUser));
  RefreshController refreshController =
  RefreshController(initialRefresh: false);
  bool shouldPop = false;
  @override
  void initState() {
    getServices();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    singleton.contextGlobal = context;
    if(!_prefs.tourShowed) ZoomDrawer.of(context)!.toggle();
    return Scaffold(
      body: WillPopScope(
        onWillPop: backHandle.callToast,
        child: Scaffold(
          body: Stack(
            children: [
              Column(
                children: [
                  appBarCustom(
                    context,
                    Strings.schedule,
                    IconButton(
                      icon: const Icon(
                        Icons.menu,
                        color: Colors.white,
                      ),
                      onPressed: () => ZoomDrawer.of(context)!.toggle(),
                    ),
                    Obx((){
                      return IconButton(
                          icon: Image.asset("assets/imgs/"+controllerNotification.icon.value),
                          onPressed: (){
                            controllerNotification.icon.value = "ic_notification_white.png";
                            pushPageCustom( const NotificationsPage());
                            //controllerOnBoarding.dataMenu.value = getMenu().elementAt(2);
                          });
                    }),),
                  Container(
                    width: double.infinity,
                    margin: const EdgeInsets.all(15),
                    decoration: const BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(15)),
                        color: Colors.white),
                    child: Padding(
                      padding: const EdgeInsets.all(15),
                      child: Column(
                        children:  [
                          Text(
                            Strings.hi + (user.fullName??"Usuario"),
                            style: const TextStyle(
                                fontSize: 23,
                                fontFamily: Fonts.fontSemiBold,
                                color: CustomColors.light_blue),
                          ),
                          const SizedBox(
                            height: 12,
                          ),
                          const Text(
                            Strings.great,
                            style: TextStyle(
                                fontSize: 19,
                                fontFamily: Fonts.fontSemiBold,
                                color: CustomColors.dark_blue_300),
                          ),
                          const SizedBox(
                            height:3,
                          ),
                          const Text(
                            Strings.newServiceSchedule,
                            style: TextStyle(
                                fontSize: 18,
                                fontFamily: Fonts.fontBook,
                                color: CustomColors.dark_blue_300),
                          ),
                          const SizedBox(
                            height: 3,
                          ),
                          const Text(
                            Strings.letsGo,
                            style: TextStyle(
                                fontSize: 19,
                                fontFamily: Fonts.fontSemiBold,
                                color: CustomColors.dark_blue_300),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 15),
                        decoration: const BoxDecoration(
                            borderRadius: BorderRadius.all(Radius.circular(15)),
                            color: Colors.white),
                        child: SmartRefresher(
                            enablePullDown: true,
                            enablePullUp: false,
                            footer: const ClassicFooter(
                              loadingText: 'Cargando...',
                              textStyle: TextStyle(
                                  fontFamily: Fonts.fontSemiBold,
                                  fontSize: 17,
                                  color: CustomColors.dark_blue_300),
                            ),
                            header: const MaterialClassicHeader(
                              color: CustomColors.white,
                              backgroundColor: CustomColors.dark_blue_300,
                            ),
                            physics: const BouncingScrollPhysics(),
                            controller: refreshController,
                            onRefresh: _onRefresh,
                            onLoading: _onLoading,
                            child: listItemsService())),
                  )
                ],
              ),
              Obx(() =>
                  Visibility(
                      visible: controllerOrder.isLoading.value,
                      child: const LoadingProgress()))
            ],
          ),
        ),
      ),
    );
  }

  Widget listItemsService() {
    return Obx(
          () =>controllerOrder.listOrderSchedule.isEmpty?emptySchedule():ListView.builder(
        itemCount: controllerOrder.listOrderSchedule.length,
        physics: const BouncingScrollPhysics(),
        shrinkWrap: true,
        itemBuilder: (_, int index) {
          return InkWell(onTap: () => openDetail(controllerOrder.listOrderSchedule[index]), child: itemListService(controllerOrder.listOrderSchedule[index], context));
        },
      ),
    );
  }

  void openDetail(Order order) {
    pushPageCustom( DetailServicePage(order: order,));
  }

  void getServices() {
    checkConnection().then((value) async {
      if (value) {
        Future callOrders = controllerOrder.getLtsOrders();
        await callOrders.then((response) {}, onError: (error) {
          showSnackBarError(error);
        });
      } else {
        showSnackBarError(Strings.errorInternet);
      }
    });
  }


  /*Refresh list*/
  void _onRefresh() async {
    getServices();
    refreshController.refreshCompleted();
  }

  /*Refresh list loading*/
  void _onLoading() async {
    await Future.delayed(Duration(milliseconds: 1000));
    if (mounted)
      refreshController.loadComplete();

  }
}
