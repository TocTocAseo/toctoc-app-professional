import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:toc_toc_prof/src/Services/controller_order.dart';
import 'package:toc_toc_prof/src/models/order.dart';
import 'package:toc_toc_prof/src/models/order/area.dart';
import 'package:toc_toc_prof/src/models/user.dart';
import 'package:toc_toc_prof/src/ui/home/sectionsMenu/order/location_order_page.dart';
import 'package:toc_toc_prof/src/ui/home/sectionsMenu/order/status_order_page.dart';
import 'package:toc_toc_prof/src/ui/home/widgetsServicesSchedule/widgets.dart';
import 'package:toc_toc_prof/src/ui/widgets/loading_progress.dart';
import 'package:toc_toc_prof/src/ui/widgets/widgets_generic.dart';
import 'package:toc_toc_prof/src/utils/colors.dart';
import 'package:toc_toc_prof/src/utils/fonts.dart';
import 'package:toc_toc_prof/src/utils/functions_utils.dart';
import 'package:toc_toc_prof/src/utils/preferences.dart';
import 'package:toc_toc_prof/src/utils/strings.dart';
import 'package:transparent_image/transparent_image.dart';

class DetailServicePage extends StatefulWidget {
  final Order order;
  const DetailServicePage({Key? key, required this.order}) : super(key: key);

  @override
  State<DetailServicePage> createState() => _DetailServicePageState();
}

class _DetailServicePageState extends State<DetailServicePage> {
  final controllerOrder = Get.put(ControllerOrder());

  var user = User.fromJson(jsonDecode(Preferences().dataUser));
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Column(
            children: [
              appBarCustom(
                  context,
                  Strings.schedule,
                  IconButton(
                    icon: const Icon(
                      Icons.arrow_back_ios_new,
                      color: Colors.white,
                    ),
                    onPressed: () => Navigator.pop(context),
                  ),
                  IconButton(
                      icon: Image.asset("assets/imgs/ic_notifications.png"),
                      onPressed: null)),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      itemHeaderClient(widget.order),
                      itemDataService(),
                      ((widget.order.type ?? "") == "gang" && widget.order.imageOrder!.isNotEmpty)
                          ? gangImage()
                          : Container(),
                      ((widget.order.gifts?.length ?? 0) != 0 )
                          ? sectionOtherActivities(widget.order)
                          : Container(),
                      ((widget.order.comments ?? '') != '')
                          ? sectionComments()
                          : Container(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 5),
                        child: buttonCustom(
                            () => pushPageCustom(StatusOrderPage(
                                  order: widget.order,
                                )),
                            Strings.startRoute,
                            CustomColors.dark_blue_300),
                      ),
                      const SizedBox(height: 30),
                    ],
                  ),
                ),
              )
            ],
          ),
          Obx(() => Visibility(
              visible: controllerOrder.isLoading.value,
              child: const LoadingProgress()))
        ],
      ),
    );
  }

  Widget itemHeaderClient(Order order) {
    return Container(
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
              const SizedBox(
                height: 10,
              ),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.max,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(
                      left: 20,
                    ),
                    child: ClipRRect(
                      borderRadius:
                          BorderRadius.all(const Radius.circular(100)),
                      child: FadeInImage.memoryNetwork(
                        fit: BoxFit.fill,
                        placeholder: kTransparentImage,
                        image: user.photoUrl ?? 'assets/imgs/ic_empty.png',
                        height: 80,
                        width: 80,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 15,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          const Text(
                            Strings.client,
                            style: TextStyle(
                                fontSize: 18,
                                fontFamily: Fonts.fontBook,
                                color: Colors.white),
                          ),
                          Text(
                            order.client?.fullName ?? '',
                            style: const TextStyle(
                                fontSize: 18,
                                fontFamily: Fonts.fontSemiBold,
                                color: Colors.white),
                          ),
                          Text(
                            addressClient(order.address!),
                            style: const TextStyle(
                                fontSize: 18,
                                fontFamily: Fonts.fontBook,
                                color: Colors.white),
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          buttonCustomIconOutLine(() {
                            pushPageCustom(LocationOrderPage(
                              address: order.address!,
                            ));
                          }, Strings.viewLocation, Colors.white,
                              Icons.arrow_forward_ios_rounded),
                          const SizedBox(
                            height: 10,
                          ),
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
    );
  }

  Widget itemDataService() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.all(15),
      decoration: const BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(15)),
          color: Colors.white),
      child: SizedBox(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                Strings.serviceNum +
                    "${widget.order.suborders!.isNotEmpty ? widget.order.suborders![0].id : '0'}",
                style: const TextStyle(
                    fontSize: 21,
                    fontFamily: Fonts.fontSemiBold,
                    color: CustomColors.light_blue),
              ),
              const Divider(),
              const SizedBox(
                height: 10,
              ),
              itemService(
                  Strings.date,
                  widget.order.suborders!.isNotEmpty
                      ? widget.order.suborders![0].dateOrder ?? ''
                      : 'dd-MM-yyyy'),
              itemService(
                  Strings.service, typeService(widget.order.type ?? '')),
              itemService(
                  Strings.hour,
                  widget.order.suborders!.isNotEmpty
                      ? widget.order.suborders![0].startHour ?? ''
                      : 'h:mm a'),
              itemService(Strings.zone, widget.order.address?.typeHouse ?? ''),
              const SizedBox(
                height: 20,
              ),
              itemService(Strings.neighborhood,
                  widget.order.address?.neighborhood ?? ''),
              //itemService(Strings.location, "kk uajuq"),
              itemService(
                  Strings.innerLock, widget.order.address?.interior ?? ''),
              const SizedBox(
                height: 10,
              ),
              itemService(
                  Strings.indications, widget.order.address?.indication ?? ''),
              const SizedBox(
                height: 10,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget listItemsOtherActivities() {
    return ListView.builder(
      itemCount: widget.order.suborders!.isNotEmpty
          ? widget.order.suborders![0].areas!.isNotEmpty
              ? widget.order.suborders![0].areas!.length
              : 0
          : 0,
      padding: const EdgeInsets.only(top: 8),
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemBuilder: (_, int index) {
        return itemOtherActivities(
            widget.order.suborders![0].areas![index].area!);
      },
    );
  }

  Widget itemOtherActivities(Area area) {
    return Column(
      children: [
        Row(
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.all(Radius.circular(5)),
              child: FadeInImage.assetNetwork(
                fit: BoxFit.cover,
                placeholder: "assets/imgs/ic_star_discount.png",
                image: area.photoUrl ?? '',
                height: 55,
                width: 60,
              ),
            ),
            const SizedBox(
              width: 10,
            ),
            Text(
              area.name ?? '',
              style: const TextStyle(
                  fontSize: 19,
                  fontFamily: Fonts.fontBook,
                  color: CustomColors.dark_blue_300),
            ),
          ],
        ),
        const SizedBox(
          height: 10,
        ),
        const Divider(),
      ],
    );
  }

  Widget listItemsExtraBenefits(Order order) {
    return ListView.builder(
      itemCount: order.gifts?.length ?? 0,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.only(top: 5),
      shrinkWrap: true,
      itemBuilder: (_, int index) {
        return itemExtraBenefit(order);
      },
    );
  }

  Widget itemExtraBenefit(Order order) {
    return Container(
      margin: const EdgeInsets.only(bottom: 5),
      child: Row(
        children: [
          Image.asset(
            "assets/imgs/ic_star_discount.png",
            width: 20,
            height: 20,
          ),
          const SizedBox(
            width: 10,
          ),
          Text(
            order.gifts?[0].gift?.giftProperties?.name ?? "",
            style: const TextStyle(
                fontSize: 19,
                fontFamily: Fonts.fontBook,
                color: CustomColors.dark_blue_300),
          ),
        ],
      ),
    );
  }

  Widget gangImage() {
    return Container(
        width: double.infinity,
        margin: const EdgeInsets.all(15),
        decoration: const BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(15)),
            color: Colors.white),
        child: SizedBox(
            child: Padding(
                padding:
                    const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Text(
                          Strings.gangService,
                          style: TextStyle(
                              fontSize: 19,
                              fontFamily: Fonts.fontSemiBold,
                              color: CustomColors.dark_blue_300),
                        ),
                      ],
                    ),
                    const SizedBox(height: 30),
                Visibility(
                  visible:true,
                      child:(
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                Strings.meters,
                                style: TextStyle(
                                    fontSize: 18,
                                    fontFamily: Fonts.fontSemiBold,
                                    color: CustomColors.dark_blue_300),
                              ),

                              Text(
                                (widget.order.meters??"") + " metros "+String.fromCharCodes(Runes('\u33A1')),
                                style: const TextStyle(
                                    fontSize: 16,
                                    fontFamily: Fonts.fontSemiBold,
                                    color: CustomColors.dark_blue_300),
                              ),
                            ],
                          )
                      )
                    ),
                    const SizedBox(height: 10),
                    const Divider(color: CustomColors.gray,),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ClipRRect(
                          borderRadius:
                          const BorderRadius.all(Radius.circular(20)),
                          child: FadeInImage.memoryNetwork(
                            fit: BoxFit.fill,
                            placeholder: kTransparentImage,
                            image: widget.order.imageOrder?[0].image ?? 'assets/imgs/ic_empty.png',
                            height: 100,
                            width: 100,
                          ),
                        ),
                      ],
                    ),
                  ],
                ))));
  }

  Widget sectionOtherActivities(Order order) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.all(15),
      decoration: const BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(15)),
          color: Colors.white),
      child: SizedBox(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                Strings.otherActivities,
                style: TextStyle(
                    fontSize: 21,
                    fontFamily: Fonts.fontSemiBold,
                    color: CustomColors.dark_blue_300),
              ),
              listItemsOtherActivities(),
              const Text(
                Strings.extraBenefits,
                style: TextStyle(
                    fontSize: 19,
                    fontFamily: Fonts.fontSemiBold,
                    color: CustomColors.dark_blue_300),
              ),
            listItemsExtraBenefits(order)
            ],
          ),
        ),
      ),
    );
  }

  Widget sectionComments() {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.all(15),
      decoration: const BoxDecoration(
          borderRadius: BorderRadius.all(Radius.circular(15)),
          color: Colors.white),
      child: SizedBox(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Image.asset(
                    "assets/imgs/ic_faq.png",
                    width: 20,
                    height: 20,
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  const Text(
                    Strings.commentsAdditional,
                    style: TextStyle(
                        fontSize: 19,
                        fontFamily: Fonts.fontSemiBold,
                        color: CustomColors.dark_blue_300),
                  ),
                ],
              ),
              const Divider(),
              Text(
                widget.order.comments ?? '',
                style: const TextStyle(
                    fontSize: 19,
                    fontFamily: Fonts.fontBook,
                    color: CustomColors.dark_blue_300),
              )
            ],
          ),
        ),
      ),
    );
  }
}
