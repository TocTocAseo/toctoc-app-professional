import 'package:flutter/material.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';
import 'package:toc_toc_prof/src/ui/widgets/widgets_generic.dart';
import 'package:toc_toc_prof/src/utils/strings.dart';

class HelpCenterPage extends StatelessWidget {
  const HelpCenterPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          appBarCustom(context, Strings.helpCenter,  IconButton(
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