import 'package:flutter/material.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';
import 'package:toc_toc_prof/src/ui/widgets/widgets_generic.dart';
import 'package:toc_toc_prof/src/utils/colors.dart';
import 'package:toc_toc_prof/src/utils/fonts.dart';
import 'package:toc_toc_prof/src/utils/strings.dart';

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    bool hasData = true;
    return Scaffold(
      body: Column(
        children: [
          appBarCustom(
              context,
              Strings.notifications,
              IconButton(
                icon: const Icon(
                  Icons.menu,
                  color: Colors.white,
                ),
                onPressed: () => ZoomDrawer.of(context)!.toggle(),
              ),
              const IconButton(
                  icon: Icon(
                    Icons.menu,
                    color: Colors.transparent,
                  ),
                  onPressed: null)),
          hasData
              ? hasNotifications(context)
              : isEmpty(context, Strings.ohNo, Strings.noData)
        ],
      ),
    );
  }

  Widget hasNotifications(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.85,
      child: ListView.builder(
          padding: const EdgeInsets.only(top: 20),
          itemCount: 3,
          itemBuilder: (BuildContext context, int index) {
            return itemOrder(context);
          }),
    );
  }

  Widget itemOrder(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Container(
        color: CustomColors.white,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                "Lorem ipsum dolor",
                style: TextStyle(
                    color: CustomColors.notification_blue,
                    fontSize: 20,
                    fontFamily: Fonts.fontSemiBold),
              ),
              SizedBox(
                height: 5,
              ),
              Text(
                "Lorem ipsum dolor sit amet, consectetur",
                style: TextStyle(
                    color: CustomColors.notification_blue,
                    fontSize: 17,
                    fontFamily: Fonts.fontBook),
              )
            ],
          ),
        ),
      ),
    );
  }
}
