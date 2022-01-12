import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:get/get.dart';
import 'package:toc_toc_prof/src/models/history/history_area.dart';
import 'package:toc_toc_prof/src/models/history/history_item.dart';
import 'package:toc_toc_prof/src/models/history/history_suborder.dart';
import 'package:toc_toc_prof/src/models/order/activity.dart';
import 'package:toc_toc_prof/src/ui/widgets/widgets_generic.dart';
import 'package:toc_toc_prof/src/utils/colors.dart';
import 'package:toc_toc_prof/src/utils/fonts.dart';
import 'package:toc_toc_prof/src/utils/strings.dart';
import 'package:transparent_image/transparent_image.dart';

class HistoryDetail extends StatefulWidget {
  final Suborders suborders;
  final HistoryItems historyItems;

  const HistoryDetail(
      {Key? key, required this.suborders, required this.historyItems})
      : super(key: key);

  @override
  State<HistoryDetail> createState() => _HistoryDetailState();
}

class _HistoryDetailState extends State<HistoryDetail> {
  final controllerHistory = Get.put(HistoryItems());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          historyOrder(context),
          Column(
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
                        Icons.arrow_back_ios_new,
                        color: Colors.transparent,
                      ),
                      onPressed: null)),
            ],
          ),

        ],
      ),
    );
  }

  Widget historyOrder(BuildContext context) {
    return AnimationLimiter(
        child: detailHistory(widget.historyItems, widget.suborders));
  }

  Widget detailHistory(HistoryItems historyItems, Suborders subOrders) {
    String direction = (historyItems.address?.typeStreet ?? "") +
        " " +
        (historyItems.address?.street ?? "") +
        " #" +
        (historyItems.address?.streetNumber ?? "");
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.only(top: 100, left: 15, right: 15),
        child: Column(
          children: [
            //Tile
            Container(
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                color: Colors.white,
              ),
              child: const Padding(
                padding: EdgeInsets.all(15),
                child: Text(
                  Strings.orderHistory,
                  style: TextStyle(
                      fontSize: 19,
                      fontFamily: Fonts.fontSemiBold,
                      color: CustomColors.text_blue),
                ),
              ),
            ),
            //Address info
            const SizedBox(height: 15),
            Container(
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                color: Colors.white,
              ),
              child: Padding(
                padding: const EdgeInsets.all(15),
                child: Column(
                  children: [
                    // Date
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        const Text(
                          Strings.date,
                          style: TextStyle(
                              fontSize: 18,
                              fontFamily: Fonts.fontBook,
                              fontWeight: FontWeight.bold,
                              color: CustomColors.black),
                        ),
                        const SizedBox(width: 5),
                        Text(
                          subOrders.date ?? "",
                          style: const TextStyle(
                              fontSize: 16,
                              fontFamily: Fonts.fontBook,
                              color: CustomColors.black),
                        ),
                      ],
                    ),
                    //Hour
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        const Text(
                          Strings.hour,
                          style: TextStyle(
                              fontSize: 18,
                              fontFamily: Fonts.fontBook,
                              fontWeight: FontWeight.bold,
                              color: CustomColors.black),
                        ),
                        const SizedBox(width: 5),
                        Text(
                          (subOrders.startHour.toString()) + ":00",
                          style: const TextStyle(
                              fontSize: 16,
                              fontFamily: Fonts.fontBook,
                              color: CustomColors.black),
                        ),
                      ],
                    ),
                    const SizedBox(height: 15),
                    //Direction
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              Strings.addressService,
                              style: TextStyle(
                                  fontSize: 18,
                                  fontFamily: Fonts.fontBook,
                                  fontWeight: FontWeight.bold,
                                  color: CustomColors.black),
                            ),
                            const SizedBox(width: 5),
                            Text(
                              direction,
                              style: const TextStyle(
                                  fontSize: 16,
                                  fontFamily: Fonts.fontBook,
                                  color: CustomColors.black),
                            ),
                            const SizedBox(width: 5),
                            Text(
                              historyItems.address?.typeHouse ?? "",
                              style: const TextStyle(
                                  fontSize: 16,
                                  fontFamily: Fonts.fontBook,
                                  color: CustomColors.black),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 15),
                    //Neighborhood
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        const Text(
                          Strings.neighborhood,
                          style: TextStyle(
                              fontSize: 18,
                              fontFamily: Fonts.fontBook,
                              fontWeight: FontWeight.bold,
                              color: CustomColors.black),
                        ),
                        const SizedBox(width: 5),
                        Text(
                          historyItems.address?.neighborhood ?? "",
                          style: const TextStyle(
                              fontSize: 16,
                              fontFamily: Fonts.fontBook,
                              color: CustomColors.black),
                        ),
                      ],
                    ),
                    //InnerLock
                    Visibility(
                      visible: (historyItems.address?.interior ?? "") != "",
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          const Text(
                            Strings.innerLock,
                            style: TextStyle(
                                fontSize: 18,
                                fontFamily: Fonts.fontBook,
                                fontWeight: FontWeight.bold,
                                color: CustomColors.black),
                          ),
                          const SizedBox(width: 5),
                          Text(
                            historyItems.address?.interior ?? "",
                            style: const TextStyle(
                                fontSize: 16,
                                fontFamily: Fonts.fontBook,
                                color: CustomColors.black),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 15),
                    //Indication
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          Strings.indications,
                          style: TextStyle(
                              fontSize: 18,
                              fontFamily: Fonts.fontBook,
                              fontWeight: FontWeight.bold,
                              color: CustomColors.black),
                        ),
                        const SizedBox(width: 5),
                        SizedBox(
                          width: MediaQuery.of(context).size.width * 0.5,
                          child: Text(
                            historyItems.address?.indication ?? "",
                            maxLines: 5,
                            style: const TextStyle(
                                fontSize: 16,
                                fontFamily: Fonts.fontBook,
                                color: CustomColors.black),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 15),
            /*Areas, activities or image*/
            Container(
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                color: Colors.white,
              ),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                child: Column(
                  children: [
                    _type(historyItems, subOrders),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 15),
            historyItems.gifts!.isNotEmpty ?Container(
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                color: Colors.white,
              ),
              child: Padding(
                padding: const EdgeInsets.all(15),
                child: Column(
                  children:  [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: const [
                        Text(Strings.extraBenefits,
                            style: TextStyle(
                                fontSize: 18,
                                fontFamily: Fonts.fontSemiBold,
                                color: CustomColors.dark_blue_300)),
                      ],
                    ),
                    Text((historyItems.gifts?[0].gift?.giftProperties?.name??"")??"",
                        style: const TextStyle(
                            fontSize: 17,
                            fontFamily: Fonts.fontBook,
                            color: CustomColors.dark_blue_300)),
                  ],
                ),
              ),
            ):Container(),
            const SizedBox(height: 15),
            Container(
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(5),
                color: Colors.white,
              ),
              child: Padding(
                padding: const EdgeInsets.all(15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children:  [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: const [
                        Text(Strings.commentsAdditional,
                            style: TextStyle(
                                fontSize: 20,
                                fontFamily: Fonts.fontBook,
                                color: CustomColors.dark_blue_300)),
                      ],
                    ),
                    SizedBox(height: 10),
                    const Image(
                      image: AssetImage('assets/imgs/ic_faq.png'),
                      height: 20,
                    ),
                    Text(historyItems.comments??"",
                        style: const TextStyle(
                            fontSize: 17,
                            fontFamily: Fonts.fontBook,
                            color: CustomColors.dark_blue_300)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  _type(HistoryItems historyItems, Suborders suborders) {
    switch (historyItems.type ?? "") {
      case "general":
        return (areaGlobal(suborders));
      case "specific":
        return (activityGlobal(suborders));
      case "gang":
        return (photo());
    }
  }

  //List area if is general type
  Widget areaGlobal(Suborders subOrders) {
    return Column(
      children: [
        const Text(Strings.activity,
            style: TextStyle(
                fontSize: 18,
                fontFamily: Fonts.fontSemiBold,
                color: CustomColors.black)),
        ListView.builder(
            padding: const EdgeInsets.all(0.0),
            shrinkWrap: true,
            itemCount: subOrders.areas!.length,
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
                      child: area(context, subOrders.areas![index]),
                    ),
                  ));
            }),
      ],
    );
  }

  Widget area(BuildContext context, Areas area) {
    return Column(
      children: [
        const SizedBox(height: 10),
        Row(
          children: [
            /*Image*/
            Padding(
              padding: const EdgeInsets.only(left: 10),
              child: ClipRRect(
                borderRadius: const BorderRadius.all(Radius.circular(10)),
                child: FadeInImage.memoryNetwork(
                  fit: BoxFit.fill,
                  placeholder: kTransparentImage,
                  image: area.area?.photoUrl ??
                      'assets/images/img_logo_toctoc.png',
                  height: 50,
                  width: 50,
                ),
              ),
            ),
            const SizedBox(width: 10),
            /*Information*/
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(area.area?.name ?? "",
                  style: const TextStyle(
                      fontFamily: Fonts.fontBook,
                      fontSize: 17,
                      color: CustomColors.black)),
              const SizedBox(height: 5),
            ]),
          ],
        ),
        const SizedBox(height: 10),
        Divider(
          height: 1,
          color: CustomColors.gray.withOpacity(0.3),
        ),
      ],
    );
  }

  //List activity if is specific type
  Widget activityGlobal(Suborders subOrders) {
    return Column(
      children: [
        const Text(Strings.activity,
            style: TextStyle(
                fontSize: 18,
                fontFamily: Fonts.fontSemiBold,
                color: CustomColors.black)),
        ListView.builder(
            padding: const EdgeInsets.all(0.0),
            shrinkWrap: true,
            itemCount: subOrders.activities!.length,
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
                      child: activity(context, subOrders.activities![index]),
                    ),
                  ));
            }),
      ],
    );
  }

  Widget activity(BuildContext context, Activity activity) {
    return Column(
      children: [
        const SizedBox(height: 10),
        Row(
          children: [
            /*Image*/
            Padding(
              padding: const EdgeInsets.only(left: 10),
              child: ClipRRect(
                borderRadius: const BorderRadius.all(Radius.circular(10)),
                child: FadeInImage.memoryNetwork(
                  fit: BoxFit.fill,
                  placeholder: kTransparentImage,
                  image:
                      activity.photoUrl ?? 'assets/images/img_logo_toctoc.png',
                  height: 50,
                  width: 50,
                ),
              ),
            ),
            const SizedBox(width: 10),
            /*Information*/
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(activity.name ?? "",
                  style: const TextStyle(
                      fontFamily: Fonts.fontBook,
                      fontSize: 17,
                      color: CustomColors.black)),
              const SizedBox(height: 5),
            ]),
          ],
        ),
        const SizedBox(height: 10),
        Divider(
          height: 1,
          color: CustomColors.gray.withOpacity(0.3),
        ),
      ],
    );
  }

  //area photo  if is gang type
  Widget photo() {
    return Column(
      children: const [
        Text(Strings.activity,
            style: TextStyle(
                fontSize: 18,
                fontFamily: Fonts.fontSemiBold,
                color: CustomColors.black)),
        /*Image*/
        /* Padding(
          padding: const EdgeInsets.only(left: 10),
          child: ClipRRect(
            borderRadius: const BorderRadius.all(Radius.circular(10)),
            child: FadeInImage.memoryNetwork(
              fit: BoxFit.fill,
              placeholder: kTransparentImage,
              image: activity.photoUrl??
                  'assets/images/img_logo_toctoc.png',
              height: 50,
              width: 50,
            ),
          ),
        ),*/
      ],
    );
  }
}
