import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:toc_toc_prof/src/Services/provider_history.dart';
import 'package:toc_toc_prof/src/animations/animate_button.dart';
import 'package:toc_toc_prof/src/models/address.dart';
import 'package:toc_toc_prof/src/models/history/history_item.dart';
import 'package:toc_toc_prof/src/models/user.dart';
import 'package:toc_toc_prof/src/ui/widgets/widgets_generic.dart';
import 'package:toc_toc_prof/src/utils/colors.dart';
import 'package:toc_toc_prof/src/utils/fonts.dart';
import 'package:toc_toc_prof/src/utils/functions_utils.dart';
import 'package:toc_toc_prof/src/utils/strings.dart';
import 'package:transparent_image/transparent_image.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({Key? key}) : super(key: key);

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  final providerHistory = Get.put(ProviderHistory());
  var listOrder = <HistoryItems>[].obs;
  //end day
  DateTime now = DateTime.now();


  @override
  void initState() {
    actionLogin(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    bool hasData = true;
    return Scaffold(
      body: Column(
        children: [
          appBarCustom(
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

                },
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
        physics: AlwaysScrollableScrollPhysics(),
        shrinkWrap: true,
        itemCount: listOrder.value.length,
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
                  child: itemHistory(context, listOrder.value[index].user,
                      listOrder.value[index].address),
                ),
              ));
        },
      ),
    );
  }

  itemHistory(BuildContext context, User? user, Address? address) {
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
                            const Image(
                              height: 80,
                              width: 80,
                              image: AssetImage('assets/imgs/ic_empty.png'),
                            )
                       /* FadeInImage.memoryNetwork(
                          fit: BoxFit.fill,
                          placeholder: kTransparentImage,
                          image: userName
                              'assets/imgs/ic_empty.png',
                          height: 80,
                          width: 80,
                        )*/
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
                            pressEvent: () {},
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

  void actionLogin(BuildContext context) {
    checkConnection().then((value) async {
      if (value) {
      var formattedDate =   formatDate(now,'yyyy-MM-dd', "es_CO");
        Future <List<HistoryItems>?>getHistory = providerHistory.getHistoryOrder(
            context, "2021-01-01", formattedDate, "0", "10");
        await getHistory.then((response) {
         listOrder.value = response??[];
        }, onError: (error) {
          showSnackBarError(error);
        });
      } else {
        showSnackBarError(Strings.errorInternet);
      }
    });
  }
}
