import 'package:flutter/material.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';
import 'package:get/get.dart';
import 'package:toc_toc_prof/src/Services/provider_on_boarding.dart';
import 'package:toc_toc_prof/src/models/data_menu.dart';
import 'package:toc_toc_prof/src/ui/home/menuDrawer/menu_page.dart';
import 'package:toc_toc_prof/src/ui/home/sectionsMenu/help_center_page.dart';
import 'package:toc_toc_prof/src/ui/home/sectionsMenu/history_page.dart';
import 'package:toc_toc_prof/src/ui/home/sectionsMenu/notifications_page.dart';
import 'package:toc_toc_prof/src/ui/home/sectionsMenu/profile_page.dart';
import 'package:toc_toc_prof/src/ui/home/sectionsMenu/schedule_service_page.dart';
import 'package:toc_toc_prof/src/utils/functions_utils.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final controllerOnBoarding = Get.put(ProviderOnBoarding());

@override
void initState() {
    super.initState();
    controllerOnBoarding.dataMenu.value = getMenu().elementAt(0);
}

  @override
  Widget build(BuildContext context) {
    final _drawerController = ZoomDrawerController();
    return ZoomDrawer(
      controller: _drawerController,
      menuScreen: Builder(
        builder: (context)=>MenuPage(
            currentItem: controllerOnBoarding.dataMenu.value,
            onSelectedItem: (value) {
              setState(()=>controllerOnBoarding.dataMenu.value = value);
              ZoomDrawer.of(context)!.close();
            },
          )
      ),
      mainScreen: getScreen(),
      borderRadius: 24.0,
      mainScreenScale: .3,
      slideWidth: 160,
      showShadow: true,
    );
  }

  getScreen() {
    switch (controllerOnBoarding.dataMenu.value.index) {
      case 1:
        return   const ScheduleServicePage();
      case 2:
        return const ProfilePage();
      case 3:
        return  const NotificationsPage();
      case 4:
        return const  HistoryPage();
      case 5:
        return  const HelpCenterPage();
    }
  }


}
