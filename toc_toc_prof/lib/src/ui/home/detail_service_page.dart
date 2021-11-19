import 'package:flutter/material.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';
import 'package:toc_toc_prof/src/ui/home/widgetsServicesSchedule/widgets.dart';
import 'package:toc_toc_prof/src/ui/widgets/widgets_generic.dart';
import 'package:toc_toc_prof/src/utils/colors.dart';
import 'package:toc_toc_prof/src/utils/fonts.dart';
import 'package:toc_toc_prof/src/utils/strings.dart';

class DetailServicePage extends StatelessWidget{
  const DetailServicePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          appBarCustom(context, Strings.schedule,  IconButton(
            icon: const Icon(
              Icons.arrow_back_ios_new,
              color: Colors.white,
            ),
            onPressed: () =>Navigator.pop(context),
          ), IconButton(
              icon: Image.asset("assets/imgs/ic_notifications.png"),
              onPressed: null)),
          Container(
            width: double.infinity,
            margin: const EdgeInsets.all(15),
            decoration: const BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(15)),
                color: CustomColors.light_blue),
            child: SizedBox(
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  children: [
                    const SizedBox(height: 10,),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        const Padding(
                          padding: EdgeInsets.only(left: 20,),
                          child: CircleAvatar(
                            radius: 30,
                            backgroundColor: Colors.redAccent,
                          ),
                        ),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 15,),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                const Text(
                                  Strings.client,
                                  style: TextStyle(
                                      fontSize: 16,
                                      fontFamily: Fonts.fontBook,
                                      color: Colors.white),
                                ),
                                const Text(
                                  "Pepito Perez",
                                  style: TextStyle(
                                      fontSize: 16,
                                      fontFamily: Fonts.fontSemiBold,
                                      color: Colors.white),
                                ),
                                const Text(
                                  "Cra. 86 a # 12g - 23",
                                  style: TextStyle(
                                      fontSize: 16,
                                      fontFamily: Fonts.fontBook,
                                      color: Colors.white),
                                ),
                                const SizedBox(height: 10,),
                                buttonCustomOutLine((){}, Strings.viewService, Colors.white),
                                const SizedBox(height: 10,),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          Container(
            width: double.infinity,
            margin: const EdgeInsets.all(15),
            decoration: const BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(15)),
                color: Colors.white),
            child: SizedBox(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 10,horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children:  [
                    const Text(
                      Strings.serviceNum,
                      style: TextStyle(
                          fontSize: 19,
                          fontFamily: Fonts.fontSemiBold,
                          color: CustomColors.light_blue),
                    ),
                    const Divider(),
                    const SizedBox(height: 10,),
                    itemService(Strings.date, "2020-12-24"),
                    itemService(Strings.service, "kk uajuq"),
                    itemService(Strings.hour, "kk uajuq"),
                    itemService(Strings.zone, "kk uajuq"),
                    const SizedBox(height: 20,),
                    itemService(Strings.neighborhood, "2020-12-24"),
                    itemService(Strings.location, "kk uajuq"),
                    itemService(Strings.innerLock, "kk uajuq"),
                    const SizedBox(height: 10,),
                    itemService(Strings.indications, "kk uajuq hìohiow  ++qw+9ey  aYD+ìoyaD90 d +A9D +90d9WQD +a d9d90qw 0yqwdy9"),
                    const SizedBox(height: 10,),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

}