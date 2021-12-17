import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';
import 'package:toc_toc_prof/src/animations/animate_button.dart';
import 'package:toc_toc_prof/src/ui/widgets/widgets_generic.dart';
import 'package:toc_toc_prof/src/utils/colors.dart';
import 'package:toc_toc_prof/src/utils/fonts.dart';
import 'package:toc_toc_prof/src/utils/strings.dart';
import 'package:transparent_image/transparent_image.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    bool hasData = true;
    return Scaffold(
      body: Column(
        children: [
          appBarCustom(context, Strings.history,  IconButton(
            icon: const Icon(
              Icons.menu,
              color: Colors.white,
            ),
            onPressed: () => ZoomDrawer.of(context)!.toggle(),
          ),  InkWell(
            onTap: (){},
            child: const Image(
              image: AssetImage('assets/imgs/ic_history.png'),
              height: 20,
            ),
          )),
          hasData
              ? hasNotifications(context)
              : isEmpty(context, Strings.sorry, Strings.noServices)
        ],
      ),
    );
  }
  Widget hasNotifications(BuildContext context) {
    return AnimationLimiter(
      child: ListView.builder(
        padding: EdgeInsets.all(0.0),
        physics: NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: 2,
        scrollDirection: Axis.vertical,
        itemBuilder: (BuildContext context, int index){
          return AnimationConfiguration.staggeredList(
              position: index,
              delay: const Duration(milliseconds: 100),
              duration: const Duration(milliseconds: 100),
              child: SlideAnimation(
                verticalOffset: 10.0,
                curve: Curves.decelerate,
                child: FadeInAnimation(
                  child: itemHistory(context),
                ),
              )
          );
        },
      ),
    );
  }
  itemHistory(BuildContext context){
    return Padding(
      padding: const EdgeInsets.only(top: 20, left: 10, right: 10),
      child: Container(
          decoration: const BoxDecoration(
              borderRadius: BorderRadius.all(Radius.circular(12)),
              color: CustomColors.white),
          child:  Padding(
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
                            borderRadius: BorderRadius.all(Radius.circular(12)),
                            color: CustomColors.dark_blue_300),
                        child: const Image(
                          height: 80,
                          width: 80,
                          image: AssetImage('assets/imgs/ic_empty.png'),
                        ),
                      )
                    ],
                  ),
                  const SizedBox(width: 10),
                  //Information
                  Container(
                    width: MediaQuery.of(context).size.width*0.6,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children:  [
                        const Text(
                          "Andrea Rozo",
                          style: TextStyle(
                              color: CustomColors.light_blue,
                              fontSize: 18,
                              fontFamily: Fonts.fontSemiBold) ,
                        ),
                        SizedBox(width: 10),
                        const Text(
                          "Servicio de 4 horas para el día 21 de Noviembre a las 08:00 am.",
                          style: TextStyle(
                              color: CustomColors.grayText,
                              fontSize: 16,
                              fontFamily: Fonts.fontBook) ,
                        ),
                        SizedBox(height: 10),
                        SizedBox(
                          width: 100,
                          height: 30,
                          child: AnimateButton(
                            pressEvent: (){},
                            body: Container(
                              decoration: BoxDecoration(
                                  border: Border.all(color: CustomColors.light_blue.withOpacity(0.5)),
                                  color: CustomColors.extra_light_blue.withOpacity(0.1),
                                  borderRadius:  const BorderRadius.all(Radius.circular(5))),
                              child:   Center(
                                child: Text(
                                  Strings.viewDetail,
                                  style: TextStyle(
                                    fontFamily: Fonts.fontMedium,
                                    fontSize: 16,
                                    color: CustomColors.light_blue.withOpacity(0.5),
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
              )
          )
      ),
    );
  }
}