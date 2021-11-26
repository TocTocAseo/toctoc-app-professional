import 'package:flutter/material.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';
import 'package:toc_toc_prof/src/ui/widgets/widgets_generic.dart';
import 'package:toc_toc_prof/src/utils/strings.dart';

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          appBarCustom(context, Strings.notifications,  IconButton(
            icon: const Icon(
              Icons.menu,
              color: Colors.white,
            ),
            onPressed: () => ZoomDrawer.of(context)!.toggle(),
          ), const IconButton(
              icon: Icon(
                Icons.menu,
                color: Colors.transparent,
              ),
              onPressed: null)),
        ],
      ),
    );
  }

}