import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:flutter_zoom_drawer/flutter_zoom_drawer.dart';
import 'package:get/get.dart';
import 'package:toc_toc_prof/src/Services/provider_history.dart';
import 'package:toc_toc_prof/src/animations/animate_button.dart';
import 'package:toc_toc_prof/src/models/address.dart';
import 'package:toc_toc_prof/src/models/history/history_item.dart';
import 'package:toc_toc_prof/src/models/user.dart';
import 'package:toc_toc_prof/src/ui/home/sectionsMenu/History/sub_order_page.dart';
import 'package:toc_toc_prof/src/ui/widgets/widgets_generic.dart';
import 'package:toc_toc_prof/src/utils/colors.dart';
import 'package:toc_toc_prof/src/utils/fonts.dart';
import 'package:toc_toc_prof/src/utils/functions_utils.dart';
import 'package:toc_toc_prof/src/utils/strings.dart';

class HistoryPageSpecificDates extends StatefulWidget {
  const HistoryPageSpecificDates({Key? key}) : super(key: key);

  @override
  State<HistoryPageSpecificDates> createState() =>
      _HistoryPageSpecificDatesState();
}

class _HistoryPageSpecificDatesState extends State<HistoryPageSpecificDates> {
  final controllerHistory = Get.put(ProviderHistory());
  //end day
  DateTime now = DateTime.now();
  DateTime _startDate = DateTime.now();
  DateTime _finishDate = DateTime.now();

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
              const IconButton(
                  icon: Icon(
                    Icons.menu,
                    color: Colors.transparent,
                  ),
                  onPressed: null)),
          hasData
              ? hasNotifications(context)
              : isEmpty(context, Strings.sorry, Strings.noServices)
        ],
      ),
    );
  }

  Widget hasNotifications(BuildContext context) {
    return AnimationLimiter(
        child: Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 15),
          const Text(Strings.filterHistory,
              style: TextStyle(
                  fontSize: 19,
                  fontFamily: Fonts.fontSemiBold,
                  color: CustomColors.black)),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [startDate(), finishDate()],
          ),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              buttonCustom((){actionDateHistory();}, Strings.search, CustomColors.dark_blue_300),
            ],
          ),
          const SizedBox(height: 15),
          Container(
              height: MediaQuery.of(context).size.height*0.589,
              child: ListHistory()),
        ],
      ),
    ));
  }

  /*Calendar start date*/
  Widget startDate() {
    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: CustomColors.gray.withOpacity(0.3),
                spreadRadius: 0.5,
                blurRadius: 10,
                offset: Offset(0, 1), // changes position of shadow
              ),
            ],
          ),
          child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                  primary: CustomColors.white,
                  shadowColor: CustomColors.gray.withOpacity(0.5),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5),
                  )),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 2, vertical: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                       formatDate(_startDate, 'yyyy-MM-dd', "es_CO") ==
                           formatDate(now, 'yyyy-MM-dd', "es_CO")
                          ? "Fecha inicio"
                          : formatDate(_startDate, 'yyyy-MM-dd', "es_CO"),
                      style: const TextStyle(
                          fontSize: 18,
                          fontFamily: Fonts.fontRegular,
                          color: CustomColors.gray),
                    ),
                    const SizedBox(width: 20),
                    const SizedBox(
                        width: 20,
                        height: 20,
                        child: Image(
                          image: AssetImage('assets/imgs/ic_down_arrow.png'),
                        ))
                  ],
                ),
              ),
              onPressed: () {
                showDatePicker(
                        context: context,
                        initialDate:
                            _startDate == null ? DateTime.now() : _startDate,
                        firstDate: DateTime(2020),
                        lastDate: DateTime.now())
                    .then((date) => {
                          setState(() {
                            _startDate = date!;
                          })
                        });
              }),
        )
      ],
    );
  }

  /*Calendar finish date*/
  Widget finishDate() {
    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: CustomColors.gray.withOpacity(0.3),
                spreadRadius: 0.5,
                blurRadius: 10,
                offset: Offset(0, 1), // changes position of shadow
              ),
            ],
          ),
          child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                  primary: CustomColors.white,
                  shadowColor: CustomColors.gray.withOpacity(0.5),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5),
                  )),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 2, vertical: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      formatDate(_finishDate, 'yyyy-MM-dd', "es_CO") ==
                          formatDate(now, 'yyyy-MM-dd', "es_CO")
                          ? "Fecha final"
                          : formatDate(_finishDate, 'yyyy-MM-dd', "es_CO"),
                      style: const TextStyle(
                          fontSize: 18,
                          fontFamily: Fonts.fontRegular,
                          color: CustomColors.gray),
                    ),
                    const SizedBox(width: 20),
                    const SizedBox(
                        width: 20,
                        height: 20,
                        child: Image(
                          image: AssetImage('assets/imgs/ic_down_arrow.png'),
                        ))
                  ],
                ),
              ),
              onPressed: () {
                showDatePicker(
                        context: context,
                        initialDate:
                            _finishDate == null ? DateTime.now() : _finishDate,
                        firstDate: _startDate,
                        lastDate: DateTime.now()
                        // DateTime.now()
                        )
                    .then((date) => {
                          setState(() {
                            _finishDate = date!;
                          })
                        });
              }),
        )
      ],
    );
  }

  Widget ListHistory() {
    return Obx(
      () => controllerHistory.listItems.isEmpty
          ? emptyHistory()
          : ListView.builder(
              padding: EdgeInsets.all(0.0),
              physics: AlwaysScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: controllerHistory.listItems.length,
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
                        child: itemHistory(
                            context,
                            controllerHistory.listItems[index].user,
                            controllerHistory.listItems[index].address,
                            controllerHistory.listItems[index]),
                      ),
                    ));
              },
            ),
    );
  }

  Widget emptyHistory() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(left: 15, right: 15, top: 15),
      decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(15),
            topRight: Radius.circular(15),
          )),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            "assets/imgs/ic_empty.png",
            width: 150,
            fit: BoxFit.fill,
          ),
          const SizedBox(
            height: 30,
          ),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 40),
            child: const Text(
              Strings.noOrder,
              textAlign: TextAlign.center,
              style: TextStyle(
                  fontSize: 19,
                  fontFamily: Fonts.fontBook,
                  color: CustomColors.dark_blue_300),
            ),
          ),
        ],
      ),
    );
  }

  itemHistory(BuildContext context, User? user, Address? address, HistoryItems historyItems) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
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
                              borderRadius:
                                  BorderRadius.all(Radius.circular(12))),
                          child: const Image(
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
                        Text(
                          (user?.fullName ?? ""),
                          style: const TextStyle(
                              color: CustomColors.light_blue,
                              fontSize: 19,
                              fontFamily: Fonts.fontSemiBold),
                        ),
                        SizedBox(width: 10),
                        Text(
                          ((address?.typeStreet ?? "") +
                              " " +
                              (address?.street ?? "") +
                              " #" +
                              (address?.streetNumber ?? "")),
                          style: const TextStyle(
                              color: CustomColors.grayText,
                              fontSize: 17,
                              fontFamily: Fonts.fontBook),
                        ),
                        SizedBox(height: 10),
                        SizedBox(
                          width: 100,
                          height: 30,
                          child: AnimateButton(
                            pressEvent: () {
                              pushPageCustom( SubOrderPage(historyItems: historyItems,));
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
                                    fontSize: 18,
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
        if (formatDate(_startDate, 'yyyy-MM-dd', "es_CO") ==
            formatDate(now, 'yyyy-MM-dd', "es_CO") ||
              formatDate(_finishDate, 'yyyy-MM-dd', "es_CO")==
                  formatDate(now, 'yyyy-MM-dd', "es_CO")) {
          showSnackBarError(Strings.noDate);
        } else {
          var startDate = formatDate(_startDate, 'yyyy-MM-dd', "es_CO");
          var fisishDate = formatDate(_finishDate, 'yyyy-MM-dd', "es_CO");
          Future<List<HistoryItems>?> getHistory = controllerHistory
              .getHistoryOrder(context, startDate, fisishDate, "0", "10");
          await getHistory.then((response) {}, onError: (error) {
            showSnackBarError(error);
          });
        }
      } else {
        showSnackBarError(Strings.errorInternet);
      }
    });
  }
}
