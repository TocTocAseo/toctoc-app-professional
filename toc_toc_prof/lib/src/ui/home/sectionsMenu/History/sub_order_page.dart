import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';
import 'package:get/get.dart';
import 'package:toc_toc_prof/src/Services/provider_history.dart';
import 'package:toc_toc_prof/src/animations/animate_button.dart';
import 'package:toc_toc_prof/src/models/address.dart';
import 'package:toc_toc_prof/src/models/history/history_item.dart';
import 'package:toc_toc_prof/src/models/history/history_suborder.dart';
import 'package:toc_toc_prof/src/models/user.dart';
import 'package:toc_toc_prof/src/ui/home/sectionsMenu/History/history_detail.dart';
import 'package:toc_toc_prof/src/ui/home/sectionsMenu/History/history_page_specific_dates.dart';
import 'package:toc_toc_prof/src/ui/widgets/widgets_generic.dart';
import 'package:toc_toc_prof/src/utils/colors.dart';
import 'package:toc_toc_prof/src/utils/fonts.dart';
import 'package:toc_toc_prof/src/utils/functions_utils.dart';
import 'package:toc_toc_prof/src/utils/strings.dart';

class SubOrderPage extends StatefulWidget {
  final HistoryItems historyItems;
  const SubOrderPage({Key? key, required this.historyItems
  }) : super(key: key);

  @override
  State<SubOrderPage> createState() => _SubOrderPageState();
}

class _SubOrderPageState extends State<SubOrderPage> {
  final controllerHistory = Get.put(ProviderHistory());
  //end day
  DateTime now = DateTime.now();


  @override
  void initState() {
    actionDateHistory();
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
                  Icons.arrow_back_ios_new,
                  color: Colors.white,
                ),
                onPressed: () => Navigator.pop(context),
              ),
              InkWell(
                onTap: () {
                },
                child: const Image(
                  image: AssetImage('assets/imgs/ic_history.png'),
                  color: Colors.transparent,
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
      child: Expanded(
          child: listHistory(widget.historyItems))
    );
  }
  Widget listHistory(HistoryItems historyItems){
    return historyItems.suborders!.isEmpty?emptyHistory():ListView.builder(
      padding: const EdgeInsets.all(0.0),
      shrinkWrap: true,
      itemCount: historyItems.suborders?.length??0,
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
                child: itemHistory(context, historyItems.suborders![index], historyItems
                ),
              ),
            ));
      },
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

  itemHistory(BuildContext context, Suborders subOrder,HistoryItems historyItems) {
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
                          image: user?.photoUrl??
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
                         const Text(
                          Strings.subOrder,
                          style: TextStyle(
                              color: CustomColors.light_blue,
                              fontSize: 18,
                              fontFamily: Fonts.fontSemiBold),
                        ),
                        const SizedBox(width: 10),
                         Row(
                           children: [
                             const Text(
                             Strings.date,
                              style: TextStyle(
                                  color: CustomColors.grayText,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: Fonts.fontBook),
                        ),
                             Text(
                             subOrder.date??"",
                               style: const TextStyle(
                                   color: CustomColors.grayText,
                                   fontSize: 16,
                                   fontFamily: Fonts.fontBook),
                             )
                           ],
                         ),
                        SizedBox(height: 10),
                        SizedBox(
                          width: 100,
                          height: 30,
                          child: AnimateButton(
                            pressEvent: () {
                              pushPageCustom( HistoryDetail(suborders: subOrder, historyItems: historyItems,));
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
