import 'package:flutter/material.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';
import 'package:toc_toc_prof/src/models/data_menu.dart';
import 'package:toc_toc_prof/src/ui/home/menu_page.dart';
import 'package:toc_toc_prof/src/ui/home/schedule_service_page.dart';
import 'package:toc_toc_prof/src/ui/onBoarding/login.dart';
import 'package:toc_toc_prof/src/utils/functions_utils.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  DataMenu currentItem = getMenu().elementAt(0);

  @override
  Widget build(BuildContext context) {
    final _drawerController = ZoomDrawerController();
    return ZoomDrawer(
      controller: _drawerController,
      menuScreen:  MenuPage(
       currentItem:currentItem,
        onSelectedItem: (DataMenu value) {
         currentItem = value;
        } ,
      ),
      mainScreen: const ScheduleServicePage(),
      borderRadius: 24.0,
      mainScreenScale: .3,
      slideWidth: 160,
    );
  }
}
